import { supabase } from '../../config/supabase.js';

export default class InstrutorDAO {
  async listar() {
    try {
      const { data, error } = await supabase
        .from('instrutores')
        .select(`
          *,
          endereco:enderecos(*),
          telefones(*)
        `)
        .order('nome');

      if (error) throw error;
      return data || [];
    } catch (error) {
      console.error('Erro ao listar instrutores:', error);
      return [];
    }
  }

  async buscarPorId(id) {
    try {
      const { data, error } = await supabase
        .from('instrutores')
        .select(`
          *,
          endereco:enderecos(*),
          telefones(*)
        `)
        .eq('id', id)
        .maybeSingle();

      if (error) throw error;
      return data;
    } catch (error) {
      console.error('Erro ao buscar instrutor:', error);
      return null;
    }
  }

  async salvar(instrutor) {
    try {
      let enderecoId = null;

      if (instrutor.endereco) {
        const { data: endData, error: endError } = await supabase
          .from('enderecos')
          .insert([instrutor.endereco])
          .select()
          .single();

        if (endError) throw endError;
        enderecoId = endData.id;
      }

      const instrutorData = {
        nome: instrutor.nome,
        email: instrutor.email,
        cpf: instrutor.cpf,
        data_nascimento: instrutor.dataNascimento,
        especialidades: instrutor.especialidades || [],
        endereco_id: enderecoId,
      };

      const { data: instData, error: instError } = await supabase
        .from('instrutores')
        .insert([instrutorData])
        .select()
        .single();

      if (instError) throw instError;

      if (instrutor.telefones && instrutor.telefones.length > 0) {
        const telefonesData = instrutor.telefones.map(tel => ({
          ddd: tel.ddd,
          numero: tel.numero,
          instrutor_id: instData.id,
        }));

        const { error: telError } = await supabase
          .from('telefones')
          .insert(telefonesData);

        if (telError) throw telError;
      }

      return await this.buscarPorId(instData.id);
    } catch (error) {
      console.error('Erro ao salvar instrutor:', error);
      throw error;
    }
  }

  async atualizar(id, instrutor) {
    try {
      const instrutorAtual = await this.buscarPorId(id);
      if (!instrutorAtual) throw new Error('Instrutor não encontrado');

      let enderecoId = instrutorAtual.endereco_id;

      if (instrutor.endereco) {
        if (enderecoId) {
          const { error: endError } = await supabase
            .from('enderecos')
            .update(instrutor.endereco)
            .eq('id', enderecoId);

          if (endError) throw endError;
        } else {
          const { data: endData, error: endError } = await supabase
            .from('enderecos')
            .insert([instrutor.endereco])
            .select()
            .single();

          if (endError) throw endError;
          enderecoId = endData.id;
        }
      }

      const instrutorData = {
        nome: instrutor.nome,
        email: instrutor.email,
        cpf: instrutor.cpf,
        data_nascimento: instrutor.dataNascimento,
        especialidades: instrutor.especialidades || [],
        endereco_id: enderecoId,
      };

      const { error: instError } = await supabase
        .from('instrutores')
        .update(instrutorData)
        .eq('id', id);

      if (instError) throw instError;

      await supabase.from('telefones').delete().eq('instrutor_id', id);

      if (instrutor.telefones && instrutor.telefones.length > 0) {
        const telefonesData = instrutor.telefones.map(tel => ({
          ddd: tel.ddd,
          numero: tel.numero,
          instrutor_id: id,
        }));

        const { error: telError } = await supabase
          .from('telefones')
          .insert(telefonesData);

        if (telError) throw telError;
      }

      return await this.buscarPorId(id);
    } catch (error) {
      console.error('Erro ao atualizar instrutor:', error);
      throw error;
    }
  }

  async excluir(id) {
    try {
      const instrutor = await this.buscarPorId(id);
      if (!instrutor) throw new Error('Instrutor não encontrado');

      const { error } = await supabase
        .from('instrutores')
        .delete()
        .eq('id', id);

      if (error) throw error;

      if (instrutor.endereco_id) {
        await supabase
          .from('enderecos')
          .delete()
          .eq('id', instrutor.endereco_id);
      }

      return true;
    } catch (error) {
      console.error('Erro ao excluir instrutor:', error);
      throw error;
    }
  }

  async buscarPorNome(nome) {
    try {
      const { data, error } = await supabase
        .from('instrutores')
        .select(`
          *,
          endereco:enderecos(*),
          telefones(*)
        `)
        .ilike('nome', `%${nome}%`)
        .order('nome');

      if (error) throw error;
      return data || [];
    } catch (error) {
      console.error('Erro ao buscar instrutores por nome:', error);
      return [];
    }
  }
}

import { supabase } from '../../config/supabase.js';

export default class CursoDAO {
  async listar() {
    try {
      const { data, error } = await supabase
        .from('cursos')
        .select(`
          *,
          instrutor:instrutores(id, nome, email)
        `)
        .order('titulo');

      if (error) throw error;
      return data || [];
    } catch (error) {
      console.error('Erro ao listar cursos:', error);
      return [];
    }
  }

  async buscarPorId(id) {
    try {
      const { data, error } = await supabase
        .from('cursos')
        .select(`
          *,
          instrutor:instrutores(id, nome, email, cpf)
        `)
        .eq('id', id)
        .maybeSingle();

      if (error) throw error;
      return data;
    } catch (error) {
      console.error('Erro ao buscar curso:', error);
      return null;
    }
  }

  async salvar(curso) {
    try {
      const cursoData = {
        titulo: curso.titulo,
        descricao: curso.descricao,
        carga_horaria: curso.cargaHoraria,
        instrutor_id: curso.instrutorId,
      };

      const { data, error } = await supabase
        .from('cursos')
        .insert([cursoData])
        .select()
        .single();

      if (error) throw error;
      return await this.buscarPorId(data.id);
    } catch (error) {
      console.error('Erro ao salvar curso:', error);
      throw error;
    }
  }

  async atualizar(id, curso) {
    try {
      const cursoData = {
        titulo: curso.titulo,
        descricao: curso.descricao,
        carga_horaria: curso.cargaHoraria,
        instrutor_id: curso.instrutorId,
      };

      const { error } = await supabase
        .from('cursos')
        .update(cursoData)
        .eq('id', id);

      if (error) throw error;
      return await this.buscarPorId(id);
    } catch (error) {
      console.error('Erro ao atualizar curso:', error);
      throw error;
    }
  }

  async excluir(id) {
    try {
      const { error } = await supabase
        .from('cursos')
        .delete()
        .eq('id', id);

      if (error) throw error;
      return true;
    } catch (error) {
      console.error('Erro ao excluir curso:', error);
      throw error;
    }
  }

  async buscarPorTitulo(titulo) {
    try {
      const { data, error } = await supabase
        .from('cursos')
        .select(`
          *,
          instrutor:instrutores(id, nome, email)
        `)
        .ilike('titulo', `%${titulo}%`)
        .order('titulo');

      if (error) throw error;
      return data || [];
    } catch (error) {
      console.error('Erro ao buscar cursos por título:', error);
      return [];
    }
  }

  async buscarPorInstrutor(instrutorId) {
    try {
      const { data, error } = await supabase
        .from('cursos')
        .select(`
          *,
          instrutor:instrutores(id, nome, email)
        `)
        .eq('instrutor_id', instrutorId)
        .order('titulo');

      if (error) throw error;
      return data || [];
    } catch (error) {
      console.error('Erro ao buscar cursos por instrutor:', error);
      return [];
    }
  }
}

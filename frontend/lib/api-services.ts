import api from './api';

export interface RegisterData {
  user: {
    email: string;
    password: string;
    name: string;
    role: 'admin' | 'manager' | 'user';
  };
}

export interface VerifyOTPData {
  email: string;
  otp_code: string;
}

export interface ResendOTPData {
  email: string;
}

export interface LoginData {
  email: string;
  password: string;
}

export interface User {
  id: number;
  email: string;
  name: string;
  role: 'admin' | 'manager' | 'user';
  email_verified: boolean;
}

export interface Post {
  id: number;
  title: string;
  content: string;
  author: {
    id: number;
    name: string;
    email: string;
  };
  created_at: string;
  updated_at: string;
}

export interface CreatePostData {
  post: {
    title: string;
    content: string;
  };
}

export interface UpdatePostData {
  post: {
    title: string;
    content: string;
  };
}

// Auth API
export const authAPI = {
  register: async (data: RegisterData) => {
    const response = await api.post('/auth/register', data);
    return response.data;
  },

  verifyOTP: async (data: VerifyOTPData) => {
    const response = await api.post('/auth/verify-otp', data);
    return response.data;
  },

  resendOTP: async (data: ResendOTPData) => {
    const response = await api.post('/auth/resend-otp', data);
    return response.data;
  },

  login: async (data: LoginData) => {
    const response = await api.post('/auth/login', data);
    return response.data;
  },

  me: async () => {
    const response = await api.get('/auth/me');
    return response.data;
  },
};

// Posts API
export const postsAPI = {
  getAll: async (): Promise<{ posts: Post[] }> => {
    const response = await api.get('/posts');
    return response.data;
  },

  getOne: async (id: number): Promise<{ post: Post }> => {
    const response = await api.get(`/posts/${id}`);
    return response.data;
  },

  create: async (data: CreatePostData): Promise<{ post: Post; message: string }> => {
    const response = await api.post('/posts', data);
    return response.data;
  },

  update: async (id: number, data: UpdatePostData): Promise<{ post: Post; message: string }> => {
    const response = await api.put(`/posts/${id}`, data);
    return response.data;
  },

  delete: async (id: number): Promise<{ message: string }> => {
    const response = await api.delete(`/posts/${id}`);
    return response.data;
  },
};

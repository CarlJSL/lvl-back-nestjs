export class AuthResponseDto {
  access_token: string;
  refresh_token?: string;
  user: {
    id: string;
    email: string;
    firstName: string;
    lastName: string;
  };
}

export class RefreshTokenDto {
  refresh_token: string;
}

export class ProfileResponseDto {
  firstName: string;
  lastName: string
  phone?: string;
  address?: string;
}

export class UserPayload {
  id: string;
  email: string;
  firstName: string;
  lastName: string;
  phoneNumber?: string;
  company?: {
    id: string;
    name: string;
  };
  role?: {
    id: string;
    name: string;
  };
}

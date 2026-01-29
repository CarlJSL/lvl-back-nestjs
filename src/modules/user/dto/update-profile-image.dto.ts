import { IsNotEmpty, IsString, IsUrl } from 'class-validator';

export class UpdateProfileImageDto {
  @IsNotEmpty({ message: 'La URL de la imagen es requerida' })
  @IsString({ message: 'La imagen debe ser un string' })
  @IsUrl({}, { message: 'La imagen debe ser una URL válida' })
  profileImage: string;
}

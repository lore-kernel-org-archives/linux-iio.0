Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146867;
	b=L3PwaI0k/irJM20eLp8b3T4ZkHKLZasxcNfV/tM0wUtFESaoOiDldTjR7Cs5LhQY7HVV
	 q/xrS8CxXBhied+TWS+PlLkLUQ2Ep8/PaLmkksuklQPSzquycyDtetHj7eHQIChIJQwmm
	 qHtpod29tFcVB4TXzU+KE2AHg9ltnr6wmptxtYJBLAWl5l9a4TgiM5LPM4dBQUW3Ulng1
	 JfWEbcORxUCpT8ntKV0vBWAd23U7HI3wUSGAKwkiOOk6IPwzKCCChPbIZMndrs+T1100+
	 3J4vXawRFlGA3/iNmfJuM+kP6OjB9AyKUcIW62SbNj3o7pIzv2IK+w1BhmNFDNpzRXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=WptSph7+Kfi0tr9CtN6nxh627RTgrZdyAcDbeS7YcDs=;
	b=mEph+I+OZkitnxffxWsI4O7ogZfwgiGzknGQiwHYJefvytGS/W/xP+vxPUaIfFOn9N3Y
	 CzEvalRfj6asKNAT7A7yODjbvZDlRu81AEO82SpgGHMdwy1cH5UEzPm1/+c40Que3uXnd
	 HZsXPLSwbMrozeUGXQH30F9dHaGLNfI+z5s1MHF768mDozVG/PFW4R6E4BacFXD6shB94
	 1SC6ecX7iBEENZ8DThvMq7z4CyS5xVb1V5QXts5Y2DYt/RxxF/BVnvVmBuYqGiXNfkUA+
	 j//AONV3kFF0BRjF//2kbswkIOFMUnrVydBzZWEULYstNBpsN6M/6QNk3QHM0exN2YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=eKC1qJbD;
	arc=none smtp.remote-ip=185.67.36.65
Received: from mout01.posteo.de (mout01.posteo.de [185.67.36.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAA6606A68F
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 17:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAA6606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=eKC1qJbD
Received: from submission (posteo.de [185.67.36.169]) 
	by mout01.posteo.de (Postfix) with ESMTPS id 3BABF240027
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 18:40:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796146859;
	bh=WptSph7+Kfi0tr9CtN6nxh627RTgrZdyAcDbeS7YcDs=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=eKC1qJbDut2S5H/AoYNM8EHaLpGbm+nLc8jbRCOBbM+wK4ccETbQJKxbMUO0g3CMb
	 Ux83cjTDXflF3MQsA/cMW4emaAOtdXQRmSY6pZXq1j53qR8ONxoJRiPI92A5H4xEH4
	 7+Ghtr7bq6mR14EZxJ5CUqZ/PtAqdzqH7uq28w2f7y5ZiCuyV10a4lcH8vsPFDx7Lo
	 DxyRvlhBP8784zZ7XAOYC7QkUjEUOpDpfnmHFNhK5yutuymi6KhSw5YPx+mQBf648g
	 JjQUhIjxKBrNktnrL2pwDxbBj5Az0pdoK39IZPwthxq+StrkldwDH/pxHdiDS/ZdJm
	 BbqKGv8eFE10Q==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jf7Th5d1sz6v4W;
	Tue,  1 Dec 2026 18:40:56 +0100 (CET)
Message-ID: <11115845d6cf228b1d9cc5ae629ea3a27dfe0550.camel@posteo.de>
Subject: Re: [RFC PATCH v8 1/4] rust: io: add FallibleIoCapable
From: Markus Probst <markus.probst@posteo.de>
To: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>, Jonathan Cameron
	 <jic23@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Igor Korotin
	 <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=	
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Andi Shyti	
 <andi.shyti@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, Mark Brown <broonie@kernel.org>, Joshua
 Crofts <crofts@kernel.org>,  Shuai Liu <847807867@qq.com>,
 linux-iio@vger.kernel.org, linux-i2c@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 17:40:58 +0000
In-Reply-To: <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
References: <20261201165508.39336-1-muchamadcoirulanwar@gmail.com>
	 <20261201165508.39336-2-muchamadcoirulanwar@gmail.com>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-u8T5H15PbDNXOJNzl1RC"
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt


--=-u8T5H15PbDNXOJNzl1RC
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 2026-12-01 at 23:55 +0700, Muchamad Coirul Anwar wrote:
> Add a fallible I/O capability for backends whose accesses may fail
> independently of address validation.
>=20
> Route try_read, try_write, try_write_reg, and try_update through the
> fallible capability. Provide a blanket implementation for infallible
> IoCapable backends so existing users retain their current behavior.
>=20
> This allows transport-backed implementations such as I2C to expose only
> fallible access while keeping infallible operations unavailable.
>=20
> Link: https://lore.kernel.org/all/DJVQ852J7SOH.26YBIJTQ9B66G@kernel.org/
> Suggested-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Muchamad Coirul Anwar <muchamadcoirulanwar@gmail.com>
> ---
>  rust/kernel/io.rs | 62 ++++++++++++++++++++++++++++++++++-------------
>  1 file changed, 45 insertions(+), 17 deletions(-)
>=20
> diff --git a/rust/kernel/io.rs b/rust/kernel/io.rs
> index a877df11a03e..b93a540c28da 100644
> --- a/rust/kernel/io.rs
> +++ b/rust/kernel/io.rs
> @@ -356,6 +356,31 @@ pub trait IoCapable<T>: IoBackend {
>      fn io_write<'a>(view: Self::View<'a, T>, value: T);
>  }
> =20
> +/// I/O backend capability for operations that may fail independently of=
 address validation.
> +///
> +/// Infallible backends implementing [`IoCapable`] also support fallible=
 operations. Backends
> +/// implementing only this trait cannot use the infallible [`Io`] access=
ors.
> +pub trait FallibleIoCapable<T>: IoBackend {
> +    /// Read from `view`, returning a transport error if the operation f=
ails.
> +    fn io_try_read<'a>(view: Self::View<'a, T>) -> Result<T>;
> +
> +    /// Write `value` to `view`, returning a transport error if the oper=
ation fails.
> +    fn io_try_write<'a>(view: Self::View<'a, T>, value: T) -> Result;
> +}
> +
> +impl<B: IoCapable<T>, T> FallibleIoCapable<T> for B {
> +    #[inline(always)]
> +    fn io_try_read<'a>(view: Self::View<'a, T>) -> Result<T> {
> +        Ok(Self::io_read(view))
> +    }
> +
> +    #[inline(always)]
> +    fn io_try_write<'a>(view: Self::View<'a, T>, value: T) -> Result {
> +        Self::io_write(view, value);
> +        Ok(())
> +    }
> +}
> +
>  /// Trait indicating that an I/O backend supports memory copy operations=
.
>  pub trait IoCopyable: IoBackend {
>      /// Copy contents of `view` to `buffer`.
> @@ -759,7 +784,7 @@ fn copy_to_slice(self, data: &mut [u8])
>      fn try_read8(self, offset: usize) -> Result<u8>
>      where
>          usize: IoLoc<Self::Target, u8>,
> -        Self::Backend: IoCapable<u8>,
> +        Self::Backend: FallibleIoCapable<u8>,
>      {
>          self.try_read(offset)
>      }
> @@ -769,7 +794,7 @@ fn try_read8(self, offset: usize) -> Result<u8>
>      fn try_read16(self, offset: usize) -> Result<u16>
>      where
>          usize: IoLoc<Self::Target, u16>,
> -        Self::Backend: IoCapable<u16>,
> +        Self::Backend: FallibleIoCapable<u16>,
>      {
>          self.try_read(offset)
>      }
> @@ -779,7 +804,7 @@ fn try_read16(self, offset: usize) -> Result<u16>
>      fn try_read32(self, offset: usize) -> Result<u32>
>      where
>          usize: IoLoc<Self::Target, u32>,
> -        Self::Backend: IoCapable<u32>,
> +        Self::Backend: FallibleIoCapable<u32>,
>      {
>          self.try_read(offset)
>      }
> @@ -789,7 +814,7 @@ fn try_read32(self, offset: usize) -> Result<u32>
>      fn try_read64(self, offset: usize) -> Result<u64>
>      where
>          usize: IoLoc<Self::Target, u64>,
> -        Self::Backend: IoCapable<u64>,
> +        Self::Backend: FallibleIoCapable<u64>,
>      {
>          self.try_read(offset)
>      }
> @@ -799,7 +824,7 @@ fn try_read64(self, offset: usize) -> Result<u64>
>      fn try_write8(self, value: u8, offset: usize) -> Result
>      where
>          usize: IoLoc<Self::Target, u8>,
> -        Self::Backend: IoCapable<u8>,
> +        Self::Backend: FallibleIoCapable<u8>,
>      {
>          self.try_write(offset, value)
>      }
> @@ -809,7 +834,7 @@ fn try_write8(self, value: u8, offset: usize) -> Resu=
lt
>      fn try_write16(self, value: u16, offset: usize) -> Result
>      where
>          usize: IoLoc<Self::Target, u16>,
> -        Self::Backend: IoCapable<u16>,
> +        Self::Backend: FallibleIoCapable<u16>,
>      {
>          self.try_write(offset, value)
>      }
> @@ -819,7 +844,7 @@ fn try_write16(self, value: u16, offset: usize) -> Re=
sult
>      fn try_write32(self, value: u32, offset: usize) -> Result
>      where
>          usize: IoLoc<Self::Target, u32>,
> -        Self::Backend: IoCapable<u32>,
> +        Self::Backend: FallibleIoCapable<u32>,
>      {
>          self.try_write(offset, value)
>      }
> @@ -829,7 +854,7 @@ fn try_write32(self, value: u32, offset: usize) -> Re=
sult
>      fn try_write64(self, value: u64, offset: usize) -> Result
>      where
>          usize: IoLoc<Self::Target, u64>,
> -        Self::Backend: IoCapable<u64>,
> +        Self::Backend: FallibleIoCapable<u64>,
>      {
>          self.try_write(offset, value)
>      }
> @@ -958,9 +983,12 @@ fn try_read<T, L>(self, location: L) -> Result<T>
>      where
>          T: AsReprMut,
>          L: IoLoc<Self::Target, T>,
> -        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
> +        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
>      {
> -        Ok(io_read!(self, try: location))
> +        let view =3D io_project!(self, try: location);
> +        Ok(T::from_repr(Self::Backend::io_try_read(io_view_as_repr(
> +            view,
> +        ))?))
>      }
> =20
>      /// Generic fallible write with runtime bounds check.
> @@ -991,10 +1019,10 @@ fn try_write<T, L>(self, location: L, value: T) ->=
 Result
>      where
>          T: AsRepr,
>          L: IoLoc<Self::Target, T>,
> -        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
> +        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
>      {
> -        io_write!(self, try: location, value);
> -        Ok(())
> +        let view =3D io_project!(self, try: location);
> +        Self::Backend::io_try_write(io_view_as_repr(view), T::into_repr(=
value))
>      }
> =20
>      /// Generic fallible write of a fully-located register value.
> @@ -1037,7 +1065,7 @@ fn try_write_reg<T, L, V>(self, value: V) -> Result
>          T: AsRepr,
>          L: IoLoc<Self::Target, T>,
>          V: LocatedRegister<Self::Target, Location =3D L, Value =3D T>,
> -        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
> +        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
>      {
>          let (location, value) =3D value.into_io_op();
> =20
> @@ -1071,12 +1099,12 @@ fn try_update<T, L, F>(self, location: L, f: F) -=
> Result
>      where
>          T: AsReprMut,
>          L: IoLoc<Self::Target, T>,
> -        Self::Backend: IoCapable<<T as AsRepr>::Repr>,
> +        Self::Backend: FallibleIoCapable<<T as AsRepr>::Repr>,
>          F: FnOnce(T) -> T,
>      {
>          let view =3D io_project!(self, try: location);
> -        view.write_val(f(view.read_val()));
> -        Ok(())
> +        let value =3D T::from_repr(Self::Backend::io_try_read(io_view_as=
_repr(view))?);
> +        Self::Backend::io_try_write(io_view_as_repr(view), T::into_repr(=
f(value)))
>      }
> =20
>      /// Generic infallible read with compile-time bounds check.

Tested-by: Markus Probst <markus.probst@posteo.de>

Thanks
- Markus Probst


--=-u8T5H15PbDNXOJNzl1RC
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsPBqMbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPSzFAP/j/VGMB2AV5WQwN8+Fez
hurFynCS4y5flwZyqmHUeWZ6qD19YOEOWMTsksuwofTq/5SmttDkqYS+9S0SYV1O
Dawq02U5LL22UjYw6/VRDqvV9TC3b9NSvlEOEGzZIszFzNdxze6HCFvOVzQZPLuj
MPk76xw+XLq+HxtId5EcknpygEswh+XLLJP2Q9yUNOhorl5DSOMb30/yWcucmUO9
LgTyAkDSjnsu6rFOHCRNZk2/xwJXIJDOYw+U8yvq4xIr7fLVlNFf9aYDhnBEBjeL
K5j+V9d2bB1yUrdoLVYrc3W6EOezLVPWEUEMVx6iB7JqlNBbjOiDmYccIhGe56M3
HIYupnuhl2JvbUfaj9kwpcdjKy/50N2Ig9dd3lqHyrP8ghGPGsKaBwki86jS9nDf
e1okNyIk82GY+nJ0uWZ9iAWHFVnTvUxKb0OBtJ89E/YGeYzylfGX+hqnWWcGYeHA
KQGch9IbEo4dZadBjfofN6mOToc6whyNXrfk9kRqsvnm3VmFLzNW+OAfVOldyqrw
NzZDo3IfP3LEIca+u1B7uBqU4tVgXM0EP6Rx7p6PYmhNY7xlm4AKkYRqEuOaWwnB
j+nZfWzVFXaJxRLpw+JLMdoRIRRBrdB53NP3Wyedd+bFx7zwqLMUdpBH7d67jFfI
r42cdcC1MYtu3Q/yapGrEYy6
=Jxla
-----END PGP SIGNATURE-----

--=-u8T5H15PbDNXOJNzl1RC--

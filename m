Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797036050;
	b=OZjGfW/rzuDgEABAysD/gXaCWXQ7PgGGyBZCiJpBMYKj2LXRHC+yplAmXOmObUOU+hSB
	 zx2L02Q/9nBGEaC2hWjFLC5MnOD/kn6zM9BiZyAegDMva9WRZwHvEYBGD6LedOE9pN/3P
	 HxOIoh2tGrCH7R2UhPU84A1d34TZv4S3rU1lVeKmBdiL8+mWXEp70WqAZuTT+gukLbB5F
	 zJpVkJNKqHSzamgpu7Ogdm4oM0qAXCNGqdst/K43Pr0bffduTt1HuGijReLHQ0Hqfr9Aw
	 tynJ/GhifW5A1n46yarfUSdAd3d9z/xLUToKzVZv0RjnyVGNkGKUYVrKfaON6vYpTMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797036050;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SyjzFwp2a3GjpH5vs9EgK2UF1atIaahNxaQ1jqU5bSk=;
	b=sbHaKrxERg1OvwMYrxWIoxUakFbAqznD+m7kos6A2Q1hxfInzliXarAiU/2oiYObY4e/
	 ZcAsMRdgxVv90LQu3E3yqRSp4gHCV3NsNRMppAfgN28Z+UGD6XhRQK9fspOhxMJmLVFZz
	 b53wwwOyl4aY6ufs5+szcIYSXHIqqU5lkKhd2DZ21ZQIGo47rPxsZJ35HSr7MA1UVetOL
	 MXs8c/QXCF3ZY9os2GY/ykPkEStsxVD5n1KLUxTAULYoffuhqTV5tvHitgq2qf2bYq9l1
	 yENahvEHZo6AqKYg7/M9DfzOXJ/q0aQP9nUVO6NB6tXs3okhn6T6neFHDxVaXbjkzow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzewLjOK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20402606A31A;
	Sat, 12 Dec 2026 00:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fzewLjOK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F71F1F00936;
	Sat, 12 Dec 2026 00:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797036050;
	bh=SyjzFwp2a3GjpH5vs9EgK2UF1atIaahNxaQ1jqU5bSk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fzewLjOKloK/iECIW3DomHIwkxBZCQfYyzgJwoS654k5DTf+JG50OlH56WjSkB+Kz
	 scmcHGilRadUckskGo5RWNjKqKcx8cAU134xTAw0zCx7igD5apH1/PYkr/UgK7jJKc
	 f7MbpapJ5QJUPlwSX7PGbz9kAoRSUN+8aXz9vNK7tzI0opGIC5vD795GIz8mEkCE40
	 FxC9PD+lZGXRga0ser9fYQW3e6c4u193x7r8cEnhrOPFViyawRBpscagPAfiLEC5/N
	 dPkfsF4lrKkaP4hBJm9g5PsAjPojXKBp8O+HEPCOfdvHxl+LmSwGNiUEebjIHsbpnX
	 aEcAAmY8o3mJg==
Date: Sat, 12 Dec 2026 00:40:43 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>, Andy
 Shevchenko <andy@kernel.org>, Yasin Lee <yasin.lee.x@gmail.com>,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 01/12] iio: proximity: hx9023s: Validate firmware size
 and register count bounds
Message-ID: <20261212004043.618c5361@jic23-hlaptop>
In-Reply-To: <20261211165831.86bdf832671e8210@analog.com>
References: <20261211153035.4095032-1-lee@kernel.org>
	<20261211153035.4095032-2-lee@kernel.org>
	<20261211165831.86bdf832671e8210@analog.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Fri, 11 Dec 2026 16:58:31 +0000
Nuno S=C3=A1 <nuno.sa@analog.com> wrote:

> On Fri, 11 Dec 2026 15:29:15 +0000, Lee Jones wrote:
> > hx9023s_send_cfg() reads header offsets and reg_count from the loaded
> > firmware blob and iterates reg_count register pairs in
> > hx9023s_bin_load() without validating fw->size against FW_DATA_OFFSET
> > or reg_count * 2.  A truncated or malformed firmware image causes
> > out-of-bounds slab reads.  In addition, returning early before
> > release_firmware() leaks the firmware struct.
> >
> > Validate fw->size >=3D FW_DATA_OFFSET and reg_count * 2 <=3D fw_size -
> > FW_DATA_OFFSET, and move release_firmware(fw) into hx9023s_cfg_update()
> > so it always runs after hx9023s_send_cfg().
> >
> > Fixes: e9ed97be4fcc ("iio: proximity: hx9023s: Added firmware file pars=
ing functionality")
> > Closes: https://sashiko.dev/#/bug/linux-ad6e310c-4cd2-4af3-86df-fcd333a=
b1b2d
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > --- =20
>=20
> Reviewed-by: Nuno S=C3=A1 <nuno.sa@analog.com>

FWIW this seems familiar.  Indeed roughly same patch was posted
a while back but was still undergoing changes.
https://lore.kernel.org/all/CAMyXUJnsV1GD0VmK_n25hqr_=3DA5Z=3Du_gCXV=3DoACg=
KuP3dSgwnQ@mail.gmail.com/

>=20
> >  drivers/iio/proximity/hx9023s.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx=
9023s.c
> > index 2a6da557f22e..4731d646c8e6 100644
> > --- a/drivers/iio/proximity/hx9023s.c
> > +++ b/drivers/iio/proximity/hx9023s.c
> > @@ -1031,6 +1031,9 @@ static int hx9023s_bin_load(struct hx9023s_data *=
data, struct hx9023s_bin *bin)
> > =20
> >  static int hx9023s_send_cfg(const struct firmware *fw, struct hx9023s_=
data *data)
> >  {
> > +	if (fw->size < FW_DATA_OFFSET || fw->size > U16_MAX)
> > +		return -EINVAL;
> > +
> >  	struct hx9023s_bin *bin __free(kfree) =3D
> >  		kzalloc(fw->size + sizeof(*bin), GFP_KERNEL);
> >  	if (!bin)
> > @@ -1041,7 +1044,8 @@ static int hx9023s_send_cfg(const struct firmware=
 *fw, struct hx9023s_data *data
> >  	bin->fw_ver =3D bin->data[FW_VER_OFFSET];
> >  	bin->reg_count =3D get_unaligned_le16(bin->data + FW_REG_CNT_OFFSET);
> > =20
> > -	release_firmware(fw);
> > +	if ((size_t)bin->reg_count * 2 > bin->fw_size - FW_DATA_OFFSET)
> > +		return -EINVAL;
> > =20
> >  	return hx9023s_bin_load(data, bin);
> >  }
> > @@ -1053,11 +1057,13 @@ static void hx9023s_cfg_update(const struct fir=
mware *fw, void *context)
> >  	int ret;
> > =20
> >  	if (!fw || !fw->data) {
> > +		release_firmware(fw);
> >  		dev_warn(dev, "No firmware\n");
> >  		goto no_fw;
> >  	}
> > =20
> >  	ret =3D hx9023s_send_cfg(fw, data);
> > +	release_firmware(fw);
> >  	if (ret) {
> >  		dev_warn(dev, "Firmware update failed: %d\n", ret);
> >  		goto no_fw;
> > --=20
> > 2.56.1.987.g2ec0ab4260-goog =20
>=20


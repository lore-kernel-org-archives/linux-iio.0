Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194956;
	b=h0zTf6egAI2Z2OVBiMqG/CU/0Cd7pStCafcHq0YLuXgLObXKS6EjTxV0lhbUVIeFC/J8
	 XTT14nRy0w17olBTztSfV1w4xeOaBXOmz3/+L/Mt2o6IzP+VelUXsLDkr0JUII3Ebpygf
	 EPhDNDKu2i30txdNrmssWGabESGF0r+QaF2huttYEY0Azsc52RQ2x5OpZsapaHeOCtPG/
	 JBzx/kcYasHk8c9YnX1JwAqJ9O03rRpJ6keAQugoHtt3fPjL9hG8A8mjixS0rXor5iWqU
	 F5kUb1Q4SlP+NbVh626XsohxXSu4sFFgcBRIJVVcnG9Pu7g9/++1VemYaMdqzWn98Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194956;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=cHZDjPbpmi8Vkyk3lZMcJT0ShjPnJP7zOvI877F9U9w=;
	b=T6fP+fWmskonyxTeVtDCfhggZNGZiacUpXyQpILgMN6xMmkrtud3PAhZkj8Xxyq1Dr/k
	 5fZr5r1Pw8y8xP1iz6/0r7e5DtWHnKG1y1SIAI5H/i3aUAWYUtBSWPkb2VdSxNe3wzz6E
	 BhysYSO7xaBLg+sNbIr7T5taz1y3Oanp7VjEX5TC6z7lC7IHvyVgA3YRBhtiv4wlPxAAF
	 dh87FW9sOZUrYdXDneyfTaRKxwKNvH+WWtY/edjldSLNQwN2e8m8X9M8jVT3rIbtSBmTK
	 a++w6TwlPV6O7UKm2Ac7RJxOUKZ0CZwO8oPMJ0pBxFQiPSjqaAKTtQRj+tpAe7V5ErQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=gSbgdUGr;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=liyuFBrv;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C095A606A31A
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 07:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C095A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=gSbgdUGr;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=liyuFBrv
DKIM-Signature: a=rsa-sha256; b=gSbgdUGrXbkWCoyCldMScE3VvjMnpl0Z0UR+FRzSy+KcH7VBNW/5RlIYb7pxs/VF/EO2ULTdLR3gefZqqj3ECjZOq+M1jgslCHREmdH3M3pWjk4QIq55FzDlD0MmhIT1ljTWVeh3rvMaP4D4DfV244hRQ6sUqZiG61eGTzoRO9JD/k5beYxxhL+/bmaaFrzCs5Nm1eDbxfYZpXKleR7S2OcFkhvoyR1UaP5dEvu+PwHFCq88O2pKRQS2MIs1ftGYaRJ/1QH6H3LkCohRNEy47sGY+T6vS8IKdQxQVHciQlWxmmuB587NsoqBJPnCamdiiR04r35hJSZ23LOrokYytA==; s=purelymail3; d=jakkapong.dev; v=1; bh=flAfnOqWs3g5VdO5fSSWJzG1kMptOLO8ROyEKtryIOI=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=liyuFBrvph2O564ns0lYBCXeLxJgljpwfl8dQRzjNU15QiSYeov3uhUma2BxvHbZSG3bF4A4bwPXnrCDFOEuQjrStkjNugT4NgTnoaGnc4pxwmNsm+YQzaLX91tMZI7//wf1roJU602UhJLnn2XuZrC4KybiVlj1h09hzf4sE29Ik8yvKkCTMxI2NEuXjNv7cWVN9FB7rI1/O/GiQjrZk6JiL33z6ggoVZstmq1MX99Jn+bJGI44d6MP6JVo9dZNunEEWq4Ah7jnqB73/YhOZrx2iyvlM+QaYl88sLwR+Lek9YplbBd2FALPaewgBz7wKD0geiUQHag0EpsVSIwRDw==; s=purelymail3; d=purelymail.com; v=1; bh=flAfnOqWs3g5VdO5fSSWJzG1kMptOLO8ROyEKtryIOI=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1119868041;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 02 Dec 2026 07:02:17 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	rayyan@ansari.sh,
	linux-iio@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH] iio: accel: kxcjk-1013: Add support for KX022-1020
Date: Wed,  2 Dec 2026 14:00:29 +0700
Message-ID: <20261202070029.94349-1-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

The KX022-1020 is documented in the binding and is used by the Microsoft
msm8226 devices (qcom-msm8226-microsoft-common.dtsi), but the driver has
no entry for it, so the accelerometer is never probed on those boards.

Support was added once before in
commit d5cbe1502043 ("iio: accel: kxcjk-1013: Add support for KX022-1020")
and reverted in
commit b01b559682f3 ("iio: accel: kxcjk-1013: Revert "Add support for KX022=
-1020"")
because adding the chip to enum kx_chipset broke the ODR start-up times
of the KX023-1025. The driver now describes each chip with a
struct kx_chipset_info, so that problem no longer exists.

The Rev 12.0 datasheets of the KX022-1020 and the KX023-1025 have the
same register map, the same CNTL1, ODCNTL (ODR encoding), INC4, WUFC,
INT_REL and CNTL3 descriptions, and the same start-up time table. They
differ in WHO_AM_I (0x14 vs 0x15), which the driver does not check.
So let the KX022-1020 use kx0231025_info, which keeps the INT1 routing
in kxcjk1013_chip_init() working.

Link: https://fscdn.rohm.com/kionix/en/datasheet/KX022-1020%20Specification=
s%20Rev%2012.0.pdf
Link: https://fscdn.rohm.com/kionix/en/datasheet/KX023-1025%20Specification=
s%20Rev%2012.0.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    This is based on the datasheets only. I do not have a KX022-1020, so it
    is untested on hardware. Rayyan added the DTS node for the msm8226
    Microsoft boards, so could you or someone with one of them test it?
   =20
    AI assistance: I used an AI assistant (Claude) to extract text from the
    two datasheets, compare their register descriptions and draft this
    message. I have double checked all registers used by kx0231025_regs
    against both datasheets.
    Build-tested (W=3D1, C=3D1) and checked with checkpatch.pl --strict;
    not tested on hardware.

 drivers/iio/accel/kxcjk-1013.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/accel/kxcjk-1013.c b/drivers/iio/accel/kxcjk-1013.=
c
index a76a2742c9c5..0f49f5a2bd78 100644
--- a/drivers/iio/accel/kxcjk-1013.c
+++ b/drivers/iio/accel/kxcjk-1013.c
@@ -1633,6 +1633,7 @@ static const struct i2c_device_id kxcjk1013_id[] =3D =
{
 =09{ .name =3D "kxcj91008", .driver_data =3D (kernel_ulong_t)&kxcj91008_in=
fo },
 =09{ .name =3D "kxtj21009", .driver_data =3D (kernel_ulong_t)&kxtj21009_in=
fo },
 =09{ .name =3D "kxtf9", .driver_data =3D (kernel_ulong_t)&kxtf9_info },
+=09{ .name =3D "kx022-1020", .driver_data =3D (kernel_ulong_t)&kx0231025_i=
nfo },
 =09{ .name =3D "kx023-1025", .driver_data =3D (kernel_ulong_t)&kx0231025_i=
nfo },
 =09{ }
 };
@@ -1643,6 +1644,7 @@ static const struct of_device_id kxcjk1013_of_match[]=
 =3D {
 =09{ .compatible =3D "kionix,kxcj91008", &kxcj91008_info },
 =09{ .compatible =3D "kionix,kxtj21009", &kxtj21009_info },
 =09{ .compatible =3D "kionix,kxtf9", &kxtf9_info },
+=09{ .compatible =3D "kionix,kx022-1020", &kx0231025_info },
 =09{ .compatible =3D "kionix,kx023-1025", &kx0231025_info },
 =09{ }
 };

base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
--=20
2.47.3


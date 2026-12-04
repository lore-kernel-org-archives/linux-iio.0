Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349217;
	b=QCUPTGzvQZYJ4SQVFbZELkmNhSq6wSp8CdzWk3NlonoS+q0CKar+yHt7/667Slqyl797
	 VQ9X3zgCwG8nTsGqeN21J47b13wmW+UU3JFP9CzjIVgOra5KMFBo/SY6WvJ8HO+uRQXLp
	 oIVC5Wmb/EXnsGaX7yUKhF+xnmCj1snGSJU0oatd35qS3kSdGxoCUTBgMq5GlKhCBuq6X
	 k7+9R0i6PwdRWR8Byh1TKbz59nXfpypirbUkMawLRw25R9GpeIQh+f7wYOIVmXlGI5C9n
	 XnWEWSte+o78+BHSVpEnUo7TeN3ZYqTHNVAvc6+rE7a9oxZn30Ve5tkwce0Res4R9Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349217;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=Dkd1mvJHTsBJVemGFUXY9Jp40oSQF750M5Kc4W8uuLw=;
	b=t/trP4a4xaBbdl/1uMhctyOefM5B/EKiTkmP1+2ntcCIYCqgWO+MiEeetA2iGf2sME0R
	 1p4zEtIvxXsLjGdKOzGsP/JwUyxh5VmPS/1Ex8XeWIL0PGnHbMukcCU9M5MtlmX/mz/dp
	 UJsCmDM4QuDt90285Xd+lB6fwHQ3T3cyVKsCiCXYN7eFw32Sg8crbbqxuGxsqzxXrfQG5
	 PKmaFFd9+aAgxg2Ik9GozuMVF/A9FynTlwJhUDO3GakFMNgKt42PYELNCUr6ziUc+ADjA
	 26rZalK+cHg2X2IB0oqUzXtSagUUO7FpkXU3F32V66zxnkoX8GNYLrl2ztQ7AoorCiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=KpnvSpOY;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=MsVYtNgr;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84C61606A32D
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 01:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84C61606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=KpnvSpOY;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=MsVYtNgr
DKIM-Signature: a=rsa-sha256; b=KpnvSpOY38/OJSyCQT1WDsPEbKHr1FA99GRqjG03tlqWFsdlgiHYDvtLUg8opLqTxyatm+paZTHEmFy5PzjHcSBQ63yZbjofstAkRqARxlX0Iaon0J3lwJuIRRMJh12tgwNKMllc9vLaORPvTXyyWpMRX4K7G0zirkze6vcbWgsVGkqO1v3X1aAmGTJ6qyoYOajhfxf0+BUVvC3v/RtJlZ+Dv091r51rN4MIMAhFqVt9DED90nOE7vH1Cg3k3rrhETD5UH+VPBssxP4MlIRsD8/2XP5IjsTe0eHOKBtvzBILWSGUXwLfjKs1qxgxLJ5YhJAgjTiM6vfV8YORZE9/PA==; s=purelymail1; d=jakkapong.dev; v=1; bh=4HN+UU8UQ4L8ExEurbi+mSvZMkAvGFLHte1/gku8yxE=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=MsVYtNgr9hatzk8UHLpbdH0pNyPM4f4SdWu3qKns5MwuHDShwTUt//wsxYpTMXvsB4aH/mzBHv2EoPIH+wECaW9Dq1vu3Bi631OLbQkJ/mYek0Cu/uBMa1DL0TjZbZjiIdS6C91XE5gqXMrCMoCQOSBCrptJ/9dPKJNZoW1st5l12dV3FrEsyOA3Jttd2BvBbkb48sF1sjeDrSm4BqQ+P49XSqsijO8DQodSHr+eJCuCHAqHwZ3nfQ4SkxExrrkJItLgIP7Uhn+a3WMi8ttrWlnbEFmPlE59dwikSme7y8H3/EHZmHa73Hs+EFIDoPM8GTe2T9+dM2CcMJXOI2mDXQ==; s=purelymail1; d=purelymail.com; v=1; bh=4HN+UU8UQ4L8ExEurbi+mSvZMkAvGFLHte1/gku8yxE=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1918810712;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 01:53:15 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	andriy.shevchenko@intel.com,
	rayyan@ansari.sh,
	crofts@kernel.org,
	linux-iio@vger.kernel.org,
	me@jakkapong.dev
Subject: [PATCH v2] iio: accel: kxcjk-1013: Add support for KX022-1020
Date: Fri,  4 Dec 2026 08:52:17 +0700
Message-ID: <20261204015217.19216-1-me@jakkapong.dev>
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

Datasheet: https://fscdn.rohm.com/kionix/en/datasheet/KX022-1020%20Specific=
ations%20Rev%2012.0.pdf
Datasheet: https://fscdn.rohm.com/kionix/en/datasheet/KX023-1025%20Specific=
ations%20Rev%2012.0.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
Reviewed-by: Joshua Crofts <crofts@kernel.org>
---

Notes:
    Changes in v2:
    - use Datasheet: tags instead of Link: (Andy, Joshua)
    - collect Reviewed-by (Joshua)
   =20
    v1: https://lore.kernel.org/r/20261202070029.94349-1-me@jakkapong.dev
   =20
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295017;
	b=lTAMtZ7PAlK9W4fIUWUE34VmJdlOrbVswVcDLSCWChbMw67TxxUjSxUx33PZ1+gZQAFx
	 JWbDYitsoh9OIIpTd8l1erH+khxSV5QpOoBmc6MswnenXkGduvLZ788L62LudyF9mlFXx
	 N36QzJuEXGmO8R4p9Xkbg4pOpzQxI5dgzuzke6xWb+ilbvhL9po6q2LzpnwwKL9zJIwyb
	 FQ5VMyuO3uxcKENN3L7ygFt29LR3+G94zewP4Teg8TlQVmTShO2qpFvKsWFSPCjNx6R26
	 LykUdRTQeY9g8QJzCayJ80clTi+ac2dZKwlt9M3HpQtkg9nTs5qEPC8KcjR6y54RQTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295017;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=m4sSb0QtXvrncgY4rie813uk75AcI/T+qJmUScM4DD4=;
	b=y4VE+vmjZcvpfGXc0hrR+bsAZNXie1EKfoxZG5/YxM3DnzjgFtMRCX3ddSbXzpw5jXH8
	 bKyfVMUzHuP6CuuXEuWAMp5kzFBhHygRXBHhZP89S0YDejnifCaCLw1/4WuCq3tduN5us
	 XuPLxwIV1pxBTrO12trEBBR/pkUUrHk7QQG923vX/YqdHMtBuN/6JqoN6lZbR2durQ2Dt
	 XOTNdCnWp0H5ANhu4G/gB1GPm0AXO4pkOu4Zi3GXAB1ddX1XbtlUcjwXRn6/BtyvUyN3b
	 T6VnBhBexlSAIgOVEymxHFjecRmmNAnQyH/1O9WSZZ0CL3Tu0neqxhaKLvoGrujH6rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=henneberg-systemdesign.com;
	spf=pass smtp.mailfrom=henneberg-systemdesign.com;
	dkim=pass header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=yr8xzdOq;
	arc=none smtp.remote-ip=212.227.126.133
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3074606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 10:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3074606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=yr8xzdOq
DKIM2-Signature:  i=1; m=1; t=1796295009;
 mf=PGpoQGhlbm5lYmVyZy1zeXN0ZW1kZXNpZ24uY29tPg==;
 rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
 d=henneberg-systemdesign.com;
 s=s1-ionos:rsa-sha256:wl2fMVFrMXuGlHsJqA53DbBMV8Re
   wygB8yu0j+D/ShxBDAuFeT39v4ZD6RtFDF3aAvhdA1h118XU0cMxDXE2ol47z2Bl8JH1jztUvic
   eK802oIFdeODr3YlynrS9PwnuEaFKCz3S9f/oINW9RUUW9sJWo9kWDFMmGAAJk5TkrzENtjiTfU
   DGaNoTTBLUf29VDgDZDglqQ0Qp778r8wTtURZrZ2t8g1G+Zi4aDe7ufmJMfqvpLG/3u8Cdsgo2Q
   kRuZEt5jPIN6r8WMS9CrYYPTSMODzPSkgZUZrevit5TNffDVVuFRp0proffYZcT++1KCjizZxWF
   2iooEnErC6ncIQ==;
Message-Instance:  m=1;
 h=sha256:
   CQbZxBSDKRpBkZyvZLipkN1emFWvFj73v/++cYRm3GA=:
   3Vi4RQNQnB2FSieEMX2eiJwqi403exfsawTz4zn4NIE=,
  sha512:
   gk0qd6z8oSVrAdO67rRvXYw0xmmfwxh0ots1GC5lhWgK9QYBaD54F/6xfWSEnjNukP/z7B8ikGfBNmKm/szagA==:
   BQt/Y0yQvQ8IXG3524zebboCEtcV7KaRRRsWkrIluRHiaoLTr5KQxdsYcwzQtzE5IVbRTFdT8Jd/vBrcdadUpA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=henneberg-systemdesign.com; s=s1-ionos; t=1796294992;
	x=1796899792; i=jh@henneberg-systemdesign.com;
	bh=m4sSb0QtXvrncgY4rie813uk75AcI/T+qJmUScM4DD4=;
	h=X-UI-Sender-Class:From:To:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=yr8xzdOqEL2uB2IgZ6Sk7BEHe5VamYM/6X8aReSPShtbpt65PqEJ/W+gtlPPPX2N
	 KIOGXKHKfdwQJ6ole+zDcEpDwXA5dAspGFJL52t9SiZX8JoVvPlSRViGTK7Od795A
	 Ivu4OVHeWaOYa/nx7iXko87PYszO3ocujNnpU+n/mGo92nCcIfY0nCga5ElrRwBdf
	 YyID+klfgmf4ZgjRF69pPaXMDm7xYBPX/ZPWGyUhAFUsnOuO8/N0RNvU+jHlcaZFw
	 pHGu+ILbGnoKGVKpajSBWnjlVARyG0/cJP427aWG6GDuY/xWF8ApIOoMKqNOJxsG4
	 ucztzOYhb4ylGC8YiA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1N1Oo7-1ybEjb2L2h-01240V; Thu, 03
 Dec 2026 11:49:52 +0100
From: Jochen Henneberg <jh@henneberg-systemdesign.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maoyi Xie <maoyixie.tju@gmail.com>,
	Jochen Henneberg <jh@henneberg-systemdesign.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH] iio: imu: bno555: Fix reset pin operation
Date: Thu,  3 Dec 2026 11:49:43 +0100
Message-ID: <20261203104944.17606-1-jh@henneberg-systemdesign.com>
X-Mailer: git-send-email 2.56.1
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
X-Provags-ID: V03:K1:EYKczxM6sceaiR+8EhueM3eXwo4iOWvrxPgeSci1z/pu+nFyRB3
 AQ74zcGhgWl63uRdjnhTNf9onxaVtzkCViTU/BJ7OHHUiEBrABy+XJ723zb0Bh0G12hTBDi
 HslUfQb9T5ueE7CGp7hupYEx8FlM+kL4o43Uc+wzxD3K9FmniBwc6LvwZUi1gPYhpkf9gW7
 e+M6Pw7Jh3kn9PS/XKHIg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:d79sXILzAFI=;Z6WYY1ZMg8XdcHd8fkdgCrVhoid
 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
 xXnz7qYlGGfi4SLTR1kBZ9LlDedg==

The reset input is low-active and this is how the dt bindinds example
configures it. However, the driver code treats it as high-active
because the gpio functions set the logical state not the physical
state.

Signed-off-by: Jochen Henneberg <jh@henneberg-systemdesign.com>
=2D--
 drivers/iio/imu/bno055/bno055.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/bno055/bno055.c b/drivers/iio/imu/bno055/bno0=
55.c
index c64c155db4f5..3791fe718b16 100644
=2D-- a/drivers/iio/imu/bno055/bno055.c
+++ b/drivers/iio/imu/bno055/bno055.c
@@ -355,9 +355,9 @@ static int bno055_system_reset(struct bno055_priv *pri=
v)
 	int ret;
=20
 	if (priv->reset_gpio) {
-		gpiod_set_value_cansleep(priv->reset_gpio, 0);
-		usleep_range(5000, 10000);
 		gpiod_set_value_cansleep(priv->reset_gpio, 1);
+		usleep_range(5000, 10000);
+		gpiod_set_value_cansleep(priv->reset_gpio, 0);
 	} else if (priv->sw_reset) {
 		ret =3D regmap_write(priv->regmap, BNO055_SYS_TRIGGER_REG,
 				   BNO055_SYS_TRIGGER_RST_SYS);
@@ -1603,7 +1603,7 @@ int bno055_probe(struct device *dev, struct regmap *=
regmap,
 	priv->xfer_burst_break_thr =3D xfer_burst_break_thr;
 	priv->sw_reset =3D sw_reset;
=20
-	priv->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_LOW=
);
+	priv->reset_gpio =3D devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIG=
H);
 	if (IS_ERR(priv->reset_gpio))
 		return dev_err_probe(dev, PTR_ERR(priv->reset_gpio), "Failed to get res=
et GPIO\n");
=20
@@ -1613,7 +1613,7 @@ int bno055_probe(struct device *dev, struct regmap *=
regmap,
=20
 	if (priv->reset_gpio) {
 		usleep_range(5000, 10000);
-		gpiod_set_value_cansleep(priv->reset_gpio, 1);
+		gpiod_set_value_cansleep(priv->reset_gpio, 0);
 		usleep_range(650000, 750000);
 	} else if (!sw_reset) {
 		dev_warn(dev, "No usable reset method; IMU may be unreliable\n");
=2D-=20
2.56.1


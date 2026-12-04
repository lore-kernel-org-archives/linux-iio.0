Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382857;
	b=b5iu+fv6mAc6NNqDuBI0d8TtkdTKXXitMqKbs6KfmyKuoikNqiJpA5syJkRSVhG+WSG5
	 KBWS4+D3+NA1MYvUHsGB2LoHpTXd7ZnJlXu4XgsIrfKAKlVbB96a9XBfGogk+pne6FXqu
	 rcgkEEG3iCvAEwyvY3gpnwVS2rY2MkerdUQO9z7bI33dW/QJHq1fUK4Xo7KsD2TVAXIez
	 f2ydlV4Vxd73RL6DvYTLu2edzIAUMoYxDe+0SlmFNDB+dCM+Z75b5vYhqKyfCMKEr1y27
	 gHshUm2qjqeO34DbMuTgiYVM0kF2C2QDT1i0IDRSm5RR8aR1ZuGAXaId5DoJcJOXWbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382857;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=43+3BWP3/zsph3wVinjtk6MvEFTf22Vcw5NEy2ZV/FU=;
	b=RWEmBhqPyWfykF02Te903Lh0NclPlmw1L2Pv+WGHlNSFySVBEuxlkWvcEj8r6Lh1YYDK
	 ek10egks5EIC7IVV2zaKz4WBXsDuRieD2PfoK15Wj/+fyOlyiH7srV5ZYXJBD1ukPz58j
	 UynKpgNP440AIGZ+0zl0UOwhdnTUvnwcj15ItO+F3N+m6i9YYAakGpZjHwDoIBD6CqYHI
	 4dweVYEJpC21aVS2/Ga+OVK9a65gaDSZVPKgKd57RQ7FVsCiMXbujSaUl9IgvZiZ06Klw
	 3+73tcQ3X3pDige3kPQ5Ksv9lax+SrAa5+77Bcc9IFD2O9u4WsO24S0oWGXZ6Rma3ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVmcXyCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5A9606A330
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVmcXyCa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382856;
	b=at72vsGG/CYf+uyzZ/hdEQfB+uxcrk2wwN/3Qer/8gDQzFbZEWcn685H7UKYhQwyruhY
	 k4Lnb1pcTDDhEvkQLMdBGBOF9OjH6VxkLBtZK3TvSQwPCjHohw7oFZf7+fuVwU28bNC+G
	 TMOMYElejDt7G3cTthpsMcyi9pRGN68xhv3Q2flJC8/u4975Idh8fSOpXFvfU7YIJkT9l
	 DrmkzBir3O4eCjvTWoIiJSRDky1et+lOc1hgDh/eQaVzcDczJ7MD6YgazuR+2SIiezKR/
	 nrAHDPzBuEdszySLi4pwRaoyVgelbucsLLbXcNZhwxyj2VTK7q74BHHQU4bnLQ23bTA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382856;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=43+3BWP3/zsph3wVinjtk6MvEFTf22Vcw5NEy2ZV/FU=;
	b=QPuF4QnuMEk6/w6f2UAH3uvhZklXUvmBR7WGp+2xQhGUILzz5GgNN7g2DbVP5x4r/dYx
	 O8iAcncl8deOnChCyFlU7tXjl5eYhdpGgoTFBBAp+RKqZMpOtKv1ty2b6DDTg/lrqEryI
	 5mf+D79ApYEWwVozcphuEu5d2EoGMp7EGoD3HjUAlmlk0QZtN4fnWp4iVo5RqoeY0A0aJ
	 Q1C+DQ6rTiAuzoUfulTvZVYzpg6C33YMlw1a0Nmu8NT7DcGIEiIRveErXKaRUQOFIS70R
	 5U2kAJalrAnzUs065rtYK+jyYvIVk6QtHKsQ2PXm3evDk2E0XrNBCmxjRqOTlxuEQUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 083B71F00A08;
	Fri,  4 Dec 2026 11:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382856;
	bh=43+3BWP3/zsph3wVinjtk6MvEFTf22Vcw5NEy2ZV/FU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gVmcXyCaaid4RkKDyxEhlYxrPEqtX0lMCgE7FWdIyse+FKgYd5ASaDQ/l36SfvmgM
	 sNvgCzKaDY69btciqei6YzwHllHKhfhdIKzvyQ6Z1kULQHeeONfNLrDfmIVa4yLR92
	 K0brKa/r24nqNeCHDxLa/zg0CFGqKQsIMDr0MnA5QZpRSkK8bQMaeSV2bpoywWY5Kd
	 EXe9GwHu/4cHXPjBYjNsGuEt+XJ0xxiuYnWv1o/uimbDhMjEdWnTBuVhoAwLnstdgu
	 pXH3vom/Xk//YU2rISEbPrO1XdEbtxxIFGbQaEZQp68UcN0o9ZvnaLLz2vGVuXox/k
	 tFcgxPhxyGNsg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42E5D4DA87;
	Fri,  4 Dec 2026 11:13:49 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:05 +0800
Subject: [PATCH v3 14/18] iio: accel: mma7455_core: support mount matrix
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261204-work-v3-14-c7b74b9bc63f@hexin.host>
References: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
In-Reply-To: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
To: linux-iio@vger.kernel.org, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Puranjay Mohan <puranjay@kernel.org>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Ramona Gradinariu <ramona.gradinariu@analog.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com, 
 He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2061;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=gaYVllos/rOW/Fyn7TDI2UGBxB0UExuTIY0C8wfyH6g=;
 b=+LOvv+Nf60EEMpHNJmmFQutve/PUFJP4GviCY77CjhhgDKGlfscegVIn+V5ebX+hAGq+x67V/
 PdaLQ6Rruo1AUnmkAkZQkkjr/csuaUHTJH1mgfBeCjaDc+gB+SPXuaT
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware (ACPI
_DSD "mount-matrix" or the devicetree property), so the orientation
reported to userspace is wrong whenever the sensor is not mounted
axis-aligned with the display.

Read the mount matrix at probe time and expose it through
IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/mma7455_core.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/iio/accel/mma7455_core.c b/drivers/iio/accel/mma7455_core.c
index a2b5bdf14d..57c1b500bf 100644
--- a/drivers/iio/accel/mma7455_core.c
+++ b/drivers/iio/accel/mma7455_core.c
@@ -61,6 +61,7 @@ struct mma7455_data {
 		__le16 channels[3];
 		aligned_s64 ts;
 	} scan;
+	struct iio_mount_matrix orientation;
 };
 
 static int mma7455_drdy(struct mma7455_data *mma7455)
@@ -209,8 +210,23 @@ static const struct iio_info mma7455_info = {
 	.write_raw = mma7455_write_raw,
 };
 
+static const struct iio_mount_matrix *
+mma7455_core_get_mount_matrix(const struct iio_dev *indio_dev,
+			      const struct iio_chan_spec *chan)
+{
+	struct mma7455_data *mma7455 = iio_priv(indio_dev);
+
+	return &mma7455->orientation;
+}
+
+static const struct iio_chan_spec_ext_info mma7455_core_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, mma7455_core_get_mount_matrix),
+	{ }
+};
+
 #define MMA7455_CHANNEL(axis, idx) { \
 	.type = IIO_ACCEL, \
+	.ext_info = mma7455_core_ext_info,\
 	.modified = 1, \
 	.address = MMA7455_REG_##axis##OUTL,\
 	.channel2 = IIO_MOD_##axis, \
@@ -267,6 +283,13 @@ int mma7455_core_probe(struct device *dev, struct regmap *regmap,
 
 	dev_set_drvdata(dev, indio_dev);
 	mma7455 = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(dev, &mma7455->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(dev, &mma7455->orientation);
+		if (ret)
+			return ret;
+	}
+
 	mma7455->regmap = regmap;
 
 	indio_dev->info = &mma7455_info;

-- 
2.53.0



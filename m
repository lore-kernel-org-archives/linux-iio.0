Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382847;
	b=Q3gyTrI9QQQJrC+8AhBCx27rzh3Is1dW52qwa35mgU8Wm6d8G6wZ6VoTCXRnuLvTvTJT
	 jw4dyUpeE75kJ6aFWdig4ZyWmP65H8cUBXUQMxwKR2GtBCMoK3UnWfRdUKj9f54cbGaIX
	 DN+mhpEjd8M6WytYDVCDkGiwlWm4os8X6EAgXT2wR+GJxDKVaTLGdTlh7FlOlgGb9yAb4
	 7YUwxMNERDVTjNCtVdR9JIFUtDg7o2FpKbeNw9KlgDzA1tiJp20jPkvkJfJeMY3vNWEhm
	 ok6SJ3V5GCrW00//s6ujB4I/KpVmVYoJ9A21rsgNX7+9jUJFRjR1n5gjw+PI9H/3iUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382847;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tnA0aSl89wYKR2dKM+EB5hz+fOZwvFw24VPRQzC/7F0=;
	b=jlANcUGZbndO7u2NHMdmml1WmBImQWaagCNVYtZvcGSrDdd/8Ka/lke4OG+zvS4kkZ6/
	 G/gsJRz95P+1M9/LRLPQFklopoynPl8N/B8PAbl0LHOFXO98WNdvTipoLmc9YdCGb5/6t
	 bUTXNki3vjYUv40+K3FDIiRp5gEgfxk4oJ5gDQQNlcEwxWyraJxqvXRMYWdA3FboRWklD
	 U+Z5xJGEPaIXJ/NbvM1MDbGZ+ISG7SYvXgpxd4KIiX2ENgDSs3lsz+K5ntakxCF4UbtD9
	 ILo/NurBp8uuHkwXv+TjVFwAO/4ZFVLiktfwrz6TyPpi6PJUVn85SnZc0TGDJvp3VvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1dpoAKu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3957606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1dpoAKu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382846;
	b=io+2KhQK38TnYTIMUB8aTsDTlPfe8OKIpzspAWFj3zJExCiEYmeByVGlgvcgtoaIrMtc
	 XgaizotGZntqQ7OY1hxBZ1mqXSguymMS8+T32rCTVPiZwwATGxXRNEJyJC9zQKu87u97f
	 CBS2hTBrD2cyRHH9EdXdjYEwlAhDaXTUvzcDC/GONYXPu10K6XD/6d9pxq7VhlCK6PeW9
	 oWrqR83sZ7yz0GwShgfPj2nj1/eNWN3ypo8dalLOENGvmyykTuCu3Us7fyxo5WYj9+IFn
	 Hy9J99GBScZ3HlpIM0G8lC3xOU+TZ4yoGSZpvoDdUte2zoJzovP5A5wIkMGznUXZzMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382846;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tnA0aSl89wYKR2dKM+EB5hz+fOZwvFw24VPRQzC/7F0=;
	b=gw+2qq4/z4CFFOpLmtmsaC0i4BtmDiuqxrkh18Rq1yUQ6Rg27zqd2CB2fwtP/VSS0Dvl
	 4JjCdkiwIRdMni/dHC0Yo/qcbcuryJDp4Nq7uI56U2MYg4tNJ5EgroITYbfoiVquRo51n
	 HBCxxPWG3b/X+g8KSu1YYOq120PY11sla4ll0nrdB+EIGqZWX76kFuENwXVSslJ31zOHN
	 QLss77mwQXxPCYCIGvUMxYXimCp9Wnl7m+BRW4aDkcm99HAt/sIiowkHpSpXUy/klfh+S
	 JAGWAWKpjw9RWTPXUBLl9G8ef4oAGFKGLW7scIxoVPrkGSzbA4Z25CEeZydBnXk+Cqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1275E1F0093B;
	Fri,  4 Dec 2026 11:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382846;
	bh=tnA0aSl89wYKR2dKM+EB5hz+fOZwvFw24VPRQzC/7F0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S1dpoAKu6G7dL3O6YGdyG0Ezw5YtD2i55sq9WScQg39zqVfwJFv9HmtyCmM/WbUxx
	 RlMSnTQbiDta3bNRumro+fN8Ppj3wgdilYNVtXWkGAc5YGB/+JdUZfv9Zx+z6HWeSk
	 +zBfPcAt6lRC38kwWNVu8TCvZAibvKa7RMVVdUGkh79cDAEdgGyU5sG8iMQTsuxv2d
	 H+FaqBD0bnpy4GDWu1QBO7rtVRMx+PhDp3U72GaRzLL8gQSuNzykSuTH4Ov1Tno2nJ
	 bWYhk/RDOjlZeYLMqF3Y9nzam7pw2ASb3smmHINLiO3UVWfdV72iOI96DzDKxGR0T4
	 J+jUCBTkuYCXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A2E24DA73;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:00 +0800
Subject: [PATCH v3 09/18] iio: accel: da280: support mount matrix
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
Message-Id: <20261204-work-v3-9-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2131;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=HgvoJ2Gui0ixJzbsPNEyF6ucZHUlaQCNY9U/fTAw/XI=;
 b=PuyRNcaRfTHHcljmL7W1rERiI0S1Ga0fyrnA6XkQARuLAiQ32qKqHMTlq2ECazDT89lp3VTxc
 eDlyEZDDCVNArk/qqhQG0O3hlhDB5516MwD2WyqcCd6bs2ThFh1X87c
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
 drivers/iio/accel/da280.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/iio/accel/da280.c b/drivers/iio/accel/da280.c
index 15acbe1c2c..20c34938ed 100644
--- a/drivers/iio/accel/da280.c
+++ b/drivers/iio/accel/da280.c
@@ -30,8 +30,18 @@
 
 static const int da280_nscale = 2395019;
 
+static const struct iio_mount_matrix *
+da280_get_mount_matrix(const struct iio_dev *indio_dev,
+		       const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info da280_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, da280_get_mount_matrix),
+	{ }
+};
+
 #define DA280_CHANNEL(reg, axis) {	\
 	.type = IIO_ACCEL,	\
+	.ext_info = da280_ext_info,\
 	.address = reg,	\
 	.modified = 1,	\
 	.channel2 = IIO_MOD_##axis,	\
@@ -52,8 +62,18 @@ struct da280_match_data {
 
 struct da280_data {
 	struct i2c_client *client;
+	struct iio_mount_matrix orientation;
 };
 
+static const struct iio_mount_matrix *
+da280_get_mount_matrix(const struct iio_dev *indio_dev,
+		       const struct iio_chan_spec *chan)
+{
+	struct da280_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
 static int da280_enable(struct i2c_client *client, bool enable)
 {
 	u8 data = enable ? DA280_MODE_ENABLE : DA280_MODE_DISABLE;
@@ -119,6 +139,13 @@ static int da280_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(&client->dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	data->client = client;
 
 	indio_dev->info = &da280_info;

-- 
2.53.0



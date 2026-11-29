Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986421;
	b=JVYzoCMU26xEyCFs1EWO9+6GDu4COlw8w4iLxJFrniCUe3XFExcwumutk6Yi6PmIq+wa
	 sR/NIUfPK0xo6lVi8CF21KZrOj9OfVIoheyzYpAFL4jjZcSsDqDe32w+DY28tgVlrfmaR
	 sMFqitpBbrRUpbVPBtJm8o67aD8/o11kqu4jhPQg478IQkaNQcXe1bQ0TVeTlCBZ74stO
	 voE1x7HJE0mhdl1Vf1fzNaaDSiPH9VduC0O7UJTd32ebEPdWws0NnN02qpLNFOOXrV8mR
	 rasjlQeTxbmY9MrSmGSI1RInuAV+b58GHyy+JFTXfnrsp2Ou558IOHK0MQL0i5H7chw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986421;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=067AuPsnBJ+sMl1IprxyYpgTvJEMXPgoMw8wVeTb7xs=;
	b=ha6RKBDzhpobGYyMuT3+ifWHdQXG8/NoQW4DoAK5CqtZFN5QBAiS7nijaPx00PwLp00u
	 RoakxUG11ECguuq/Sf67NjD45qqvuF87y/p3bYhAGO38yXJ15xIaCA7gdrz3RyBqHs4YD
	 DL3uptq82FfnQGbozcVasnorjWD8QDTosoDs2e+TXIt1HwjGzpfYZ9OyMf8k4dcX309xS
	 /lANbWl5sxxIa/1vgO8dwaPEzD0N1fbNaNVQ4qx3bFIq+5mTVo2chvyNYrsxOy0Yt1bMq
	 5/5sZgmo9XYMWX47uIUpcwxTsP6GXCYS4rhQtFBWXSWNjSn37daDR8zwsj9qmBMEiug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9sE5KCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 861A6606A31C;
	Sun, 29 Nov 2026 21:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V9sE5KCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83FBF1F000C1;
	Sun, 29 Nov 2026 21:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986420;
	bh=067AuPsnBJ+sMl1IprxyYpgTvJEMXPgoMw8wVeTb7xs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V9sE5KCWYJGuuPTPF51/wJRs4UraxcsMni85+ehE39/fKVUhCt1s2PybdIyq+vOSh
	 ClHmcyhDgEJswfsnSaYsHIRzBoYNIubG6Y7KzLVzfTFBlQ2BCtjBFCWAZEv5bEcvIg
	 YjmyJ9qd7+ufrdaEsZVHwVOmA8DhlCJ/d9XhhSehEcwel1gtZ/HiNU1/jdvJpejT+b
	 E/fV6C8MIiojSPTq5eN0uhfuHhZKhIDZ2jeU0Tp2bwhxiufT86xXXsPtRiS0R5bG1w
	 9BFBKb0mseRWvkTztkp5WoT/JPvF1u9svoPExZKIQ+HbaDzhWd6ea+ynS+DY5ZZYHm
	 igRMaOp/hpncg==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:15 +0000
Subject: [PATCH 04/25] iio: accel: bma220: return error if triggered buffer
 setup fails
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-messing-fixes3323-v1-4-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1141;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=rz8GqkGkd5o9LogHYy2LoTOizi+OVR5cx/LurwesARU=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPZp1LKvQQvObcF3sghlDRMDR1skb2O53F7X
 9QEH6thGZ2JAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2REcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiFwjEACXUQeduiggOoMl74Bls+2PiUcFGNUftoMjAqFQAjxqDBT
 6tAk9mxa1ggNjvhOyxgMQxgSaq4LlmMJDnQdmuFTDFc0WUg60i7JmjYxr1S2DM9/ARtAJdudkH/
 EMx5s1VB6qRzBvtm3/icGPv6l47eVFHPtjGj8/HZziVmUPPC88XsQu8LmECDf+BSmX4jI7lFS/u
 oRUaGOVTBL0dLPXS91gJAvwdQ/4k3Sekzcqb0gKmMc0EmW4Mle0JPnsZLsd+11VC6ao83eWq0PL
 Z8ytopy9FLmZI9zq7DfTLTtJCEisrE9xU0HCAM38iBzSlIiIKFv0IZlpyU1Py4WTZyWzEJ5r48e
 xQXmBpMRiyPX3Z/CTYJuc3lA5iCGmbrHHix5pJSyQwnZFNIrE9t+1NZGgnxtgAzrqX7/01cy7Nf
 /cs3LpI2+uegGWvk6aSHXcPh5fxT+SWKoHx+QjKam3otZy8MlmXNLRrd5/0QBGLxszYZkTpGjr/
 1Nlnr0ltb7I4RJ3dJ85F2i+C2S/P0vaAbwBgsrOvgrFPeBMbTNn2MP0ZI2XqnsotXrKqSZAqMSs
 ORLFOxlnBdB2Nd3Fqpnfgm4gZeaAE35tik9GW4tKftTEx3lblUDzjGpC1iAVx3WsUDmW0KTjgD3
 KybCXNE3CxF6ykx82UkMloawYa4YClSrTxxOGIg==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The conversion to dev_err_probe() dropped the return of the error code
when devm_iio_triggered_buffer_setup() fails. Probe then carries on and
registers the IIO device without a buffer.

Return the error as was done prior to that change.

Fixes: 5c27f1332282 ("iio: accel: bma220: migrate to regmap API")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/accel/bma220_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c..4771352dee68 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -554,7 +554,7 @@ int bma220_common_probe(struct device *dev, struct regmap *regmap, int irq)
 	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
 					      bma220_trigger_handler, NULL);
 	if (ret < 0)
-		dev_err_probe(dev, ret, "iio triggered buffer setup failed\n");
+		return dev_err_probe(dev, ret, "iio triggered buffer setup failed\n");
 
 	return devm_iio_device_register(dev, indio_dev);
 }

-- 
2.56.1


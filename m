Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986431;
	b=UpLsm0RVTabKNyG5oIeMgYANmSNylWuZbC6aBXaxBTDT2C4x59Hmp0tbiW9aQpwpvTxT
	 1gOP8bJNr/9553RAl3Ec7biweJdhv/3cx/8ARTu4IATQEv2ZxzQDu/+O1v04x5FAgWTLc
	 lQ4SyjTI9NiwifZRtw2NnuBum22+g102h/GYgqxvyl21LtVNyZRS2PUrxnIEBhjR39I4m
	 em844j2Nt54tNb3hBcgSdGgZ42R4GKd/8ATza82x3meHobAYANKx5kPHI+ks3ZnSzXlJF
	 g+ZYJCjQ4LkyXPjdijS/I5y4U8OATvi8gAVJZ/z2HmluZ1vZ73MEhm4j0KvFWiMxyBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986431;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=l50P8j32PIKKR1bAWM8Tx9R+IgdO8yLsLCTmk3ph608=;
	b=3z+P8UZZ0ADqSRqDm3W3vuACmZEmJoF7Ej2U3j5EDKpWGG/2CsyAQnRd15Y6gPWsxAC3
	 aOfq7gUhoZWA8jbxbyx8zAYm15m72lVeGc+rQNOcZU3/MPYfYNLkuCSDn2YoTlWhXA3PK
	 /Vfz+MYFhycb6PKEgCobTCI/q/viGiIcGi9IqnM7mem1iU81NQ5cdck451BlWegFYeXK/
	 IA0tI8ghgG4LMeUmD30bKkDBPTeSUxHxlVbYQQvGbwR0RpSFIKxtpYfdNuRoiWkrtHan+
	 klPPRrlSbjGE4h8Smqu4wtDjQlWZbpaMUtZ6ie2VnROPpcT7AYkue8us0tW8+PpfODw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcQ8Rgmm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D603E606A31C
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 21:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcQ8Rgmm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EE2B1F00924;
	Sun, 29 Nov 2026 21:07:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986431;
	bh=l50P8j32PIKKR1bAWM8Tx9R+IgdO8yLsLCTmk3ph608=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AcQ8RgmmZoa4LJLYIz/myD8h1K/6bVDF8UFQtwGDiwhCS+ZkYD7Z/ESNNnTSrDahC
	 6s7QeRNUjH/6Mxdjn7BMYm8+fkglfmVNN8Vaqotao7GUPtmwyGjfU+qaC1wuAmdaXC
	 qm9yCqnqAUIP60UVTJwFKu3sxi9WJLIyPOvjYND3Zs448XiOc4Eo6H6lJHhIvfa4oL
	 4eqfi6jRuenmkePJEHeb/K/YAT8P96V/0YENp8azGnImC0bK8kuFuK6eJ4A45y5i6Y
	 QiHe9q3ZcOhBuO3XcVZZ/c9xdrs4KHBJwwLTm4ITKupxBg5xJPWzl6ZgweZjwNHqIP
	 c7Z7OSjQEwKLQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:17 +0000
Subject: [PATCH 06/25] iio: adc: ti-ads124s08: don't push data if reading a
 channel fails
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
Message-Id: <20261129-messing-fixes3323-v1-6-f01aa73aa628@oss.qualcomm.com>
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
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2233;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=mmuXzz+wFBjnffbTnmqzqAZeRWPrXn20YLncrv7IoIg=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPaAXNmEEyAyOQ/ev0JiYXtGK+I8Gh1VQqgn
 PI/zKdLQQeJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2hEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiJ8TD/0Uybzo8YnaWO0+WTMdk0sh4t910r/CqlXPMZeWrioW0yA
 /Fy6O7kORrmIU2ogx7iTSKNNTBFw7dy8GVBHnLFTYEbPRpwDVMehTpdRLolPFODL9xlwer++Y+k
 0qIzOvdSwhoM0wt2il9SJGWgKJO3RmH+EpSkUnAHPBPn5librhEhv9t2N7SvlZM+luKnO6ojSLG
 z3QnBjeNuLEDrbz5rneK1SzD3Co2BpNIP6I7qhrbhdzbLqIcjBGUHcM+bH0tYpzsmBDhkKUlLpo
 EUv0WHD/uSnljyo3EFE6+x2q+hGjjk5YDAtJQDJfn9YY5W3VwgECN393h5wawIWrbQSaJn17EEc
 rFIxtbPvkQS+i99d8FA2d4JPwyilSgZGX0J4foMJwXN3NVMQid2ieJvSlcgciSG0CXe9V8eenow
 3UBhcoC94d5oVdZms2rmx2NVcR/FKjSIQsK9wmTHRZkKbG3yGEZRoQxyubChf57KJveIirOCTDi
 r9UcX4NvFCeJf1OoNgHv2w2fE8jy86Kr7flqlPaaDC61rNNtlTreMuV6s7y0jWYUgi+n8i/SwXB
 jNAYBji7jqoULvaOl0WsYSfcz/+eN0ET/1p/H7mtb7o0dltCovKHH3VcwM0uefCXLkUADVMIZ5p
 nqtWTGym4/RDzAhZZa5V1CNMARGp/cVYiKLKS1Q==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The trigger handler only logs an error if setting the input mux,
starting or stopping a conversion fails, and goes on to push the
buffer anyway. Worse, if the SPI transfer in ads124s_read() fails, the
negative error code is stored in the buffer as if it were a sample.

Skip pushing the buffer on each of these errors, and add an
error message for the read failure to match the others.

Fixes: e717f8c6dfec ("iio: adc: Add the TI ads124s08 ADC code")
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
Found during preparation of a rework (LLM assisted). This code
will get cleaned up a lot as part of that, so for now the minimal
rather ugly approach is used.
---
 drivers/iio/adc/ti-ads124s08.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/ti-ads124s08.c b/drivers/iio/adc/ti-ads124s08.c
index 49fbc63508ac..4731513483b3 100644
--- a/drivers/iio/adc/ti-ads124s08.c
+++ b/drivers/iio/adc/ti-ads124s08.c
@@ -281,17 +281,29 @@ static irqreturn_t ads124s_trigger_handler(int irq, void *p)
 	iio_for_each_active_channel(indio_dev, scan_index) {
 		ret = ads124s_write_reg(indio_dev, ADS124S08_INPUT_MUX,
 					scan_index);
-		if (ret)
+		if (ret) {
 			dev_err(&priv->spi->dev, "Set ADC CH failed\n");
+			goto out_notify;
+		}
 
 		ret = ads124s_write_cmd(indio_dev, ADS124S08_START_CONV);
-		if (ret)
+		if (ret) {
 			dev_err(&priv->spi->dev, "Start ADC conversions failed\n");
+			goto out_notify;
+		}
+
+		ret = ads124s_read(indio_dev);
+		if (ret < 0) {
+			dev_err(&priv->spi->dev, "Read ADC data failed\n");
+			goto out_notify;
+		}
+		priv->buffer[j] = ret;
 
-		priv->buffer[j] = ads124s_read(indio_dev);
 		ret = ads124s_write_cmd(indio_dev, ADS124S08_STOP_CONV);
-		if (ret)
+		if (ret) {
 			dev_err(&priv->spi->dev, "Stop ADC conversions failed\n");
+			goto out_notify;
+		}
 
 		j++;
 	}
@@ -299,6 +311,7 @@ static irqreturn_t ads124s_trigger_handler(int irq, void *p)
 	iio_push_to_buffers_with_ts(indio_dev, priv->buffer, sizeof(priv->buffer),
 				    pf->timestamp);
 
+out_notify:
 	iio_trigger_notify_done(indio_dev->trig);
 
 	return IRQ_HANDLED;

-- 
2.56.1


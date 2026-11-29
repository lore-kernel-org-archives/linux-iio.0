Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986407;
	b=I1d9ilmBvGKGOPjgtA3nETq9gBaBt/DAxW8soru1hQmDOKuBKoQ+cImGxazTScrwh8dd
	 Phv39SOV9lIIVqEDOhFKBwb3ejC8Yu7mkijdT7RgXuRnFSX55eQO7UMMUxFPlmnkM8Rug
	 7pVclMxjV+kCOrPEKiEAnpBYt+ed70byUB/quWElSGO6bKVJk7oaTdD+JmL8h3ICRngDw
	 1jO1THjTluIO71BREQFdSE1pbDq2PT/rFpvM4F4pQBb2ZQ+OAvlagZSG7YTkyux2lF6ho
	 BjjJBX49zWRmuzO0FEh3wM5sX74+p2nR6ic/VIqQw87FxgLbqO+jVXhCik/ms3RJNCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986407;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AX1NoXSGUhXnLOwUHb31oS91V8rMzeePG4RfsEO5gs4=;
	b=sgQQV2imTugYua9sq4WfosZr4SZLQRgvp1glYziRmpHzvCgoMKgb0lVhBUrAQ+fAuFUG
	 qAYJniKGqlInXs4o2lMuw5/lqLtwZfKGDyK7T67u/FMtg/KFDxXjvSW382Tjq3d5wS2SW
	 w3Qmp7IJXz3HqM74VxgJrw2nZKoPG3HRK0zWuNiZeMZnctTw/l/u5Hrwmjl8n8W6hdN2Q
	 YTV2GompYh8w/r6gsGBMnkmcavkFnYyvoKhWD39dk7Mz+cp4GlTVp7Sa5Z75s/6Wh4Nmw
	 ggliqfLDWAwF49D+9ipUL881/uxf+icBTLyMYbma6xsyUs3+gGPjyCsVefDHxvfI6tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTq8Sa8X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA153606A325;
	Sun, 29 Nov 2026 21:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTq8Sa8X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 339D61F0089B;
	Sun, 29 Nov 2026 21:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986407;
	bh=AX1NoXSGUhXnLOwUHb31oS91V8rMzeePG4RfsEO5gs4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KTq8Sa8XzwJkvv77e0EpcPTo6NWUYcIeaC59wBmLsLZ8ovf49ot0KWGx5bby8qLG/
	 LCEXh2NFGcYWhtkRIc/eJwXiyU5ig6cns3V2Dkl1/USyEA9wuXahjC4P4Qt/rcv94J
	 pSPQcfs0YJ1lEKim9blcSzXKWwejUXGwxD9LagGtQlx3YAC/qWYifqHRqFCE7sWrq6
	 JJPEhbS/rem//VJApgKxYkhrK15Gl6FWJ3bhmnxEUDAllVWMoIKPJARi63QCg/cUwe
	 sXh7fnR+I0zvGCgPR19A+niOD9MotW2CGAgAMpk5YLkvztYwCEytKhiD19++9cyoPt
	 ExoKdUZtyV78Q==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:12 +0000
Subject: [PATCH 01/25] iio: adc: ti-ads131e08: fix the size of the scan
 buffer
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
Message-Id: <20261129-messing-fixes3323-v1-1-f01aa73aa628@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2294;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=Od1W1jgbDS6b4/yzop3xDOaqtHRd6LzKBaIdl/IrHUM=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPZC1xAxkZlLhKCpQ67vg4RnYFb92CSj9vUV
 Y9Bl4vRxFKJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2REcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiHFoEACdsCPGlW3lLqEIACavxciRceWoEf6i9HigQTaqgczb53N
 Wa8B0rVl1CIJNhRfyJBc3c5nlIc8mcC6qTpgfnXMm/YwboPwblkUJ8gEycLNS78SdHBha0HaGT6
 g3XoBJpOxhZNewkPc9F9PmgVSWyEABYvXNUiLte92+RAG+2AwaXHDw8o/G0STPsJAMlN64UpjG2
 soKs5SGU9U51QNv6jSkH338cRJi6X4XEu5GfLNI0lscTbkShP8sAPEDK67Rul+GiTxzuAYQBZK0
 30ofXlqtQW71gK3U81Lcz4dOe43PE3JBtWs3QyRmwq8izBgV2D+5Ju7vK9NqHPB9N1jrnrFljCg
 fmRC2XpJ3nS9A8o2dRRs2lEGLfNxvaoXt0tpg4X00QKLxWgYK5blhwYDCbNAo9UyDirL5bxwW93
 L3cILGVXFPQAeKXPYOi1YVQ7lepPWBppRN5pSJLJvy75+tM7UX0Qh+ai+k3A9aDtr0bm3pePlJz
 oHMtdkzzxf8D2s0w1eJi+UJK6syi8oJc3rfupbyJqh8Oo0YqPxm8eELofiR+haNEl9GZ76EMDDg
 txis1goDzolvtQ0dVEOjlDsI2yQ2j5inr4Qkp3fNpITQb+Yu7HJ3DHUrd55o5lrGJm4IW1Nn+n8
 d8PsD+UnBkzwqH887eLPdYgREJ3zvLFTUApXIxw==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Each channel in the scan is __be32, but the scan buffer is sized for only
3 bytes per channel. If 7 or more channels + timestamp are enabled then
the buffer is too small and the check in iio_push_to_buffers_with_ts() will
reject the scan.

Declare the buffer with IIO_DECLARE_BUFFER_WITH_TS() as an array of
__be32, one for each possible channel, and drop unused
ADS131E08_NUM_STORAGE_BYTES.

Fixes: d935eddd2799 ("iio: adc: Add driver for Texas Instruments ADS131E0x ADC family")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
Found by an LLM during some rework that touched this code.
---
 drivers/iio/adc/ti-ads131e08.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/ti-ads131e08.c b/drivers/iio/adc/ti-ads131e08.c
index 14462a03fcdc..c120b26ae599 100644
--- a/drivers/iio/adc/ti-ads131e08.c
+++ b/drivers/iio/adc/ti-ads131e08.c
@@ -69,7 +69,7 @@
 #define ADS131E08_NUM_DATA_BYTES_MAX	24
 #define ADS131E08_NUM_DATA_BYTES(dr)	(((dr) >= 32) ? 2 : 3)
 #define ADS131E08_NUM_DATA_BITS(dr)	(ADS131E08_NUM_DATA_BYTES(dr) * 8)
-#define ADS131E08_NUM_STORAGE_BYTES	4
+#define ADS131E08_MAX_CHANNELS		8
 
 enum ads131e08_ids {
 	ads131e04,
@@ -100,10 +100,7 @@ struct ads131e08_state {
 	unsigned int reset_delay_us;
 	unsigned int readback_len;
 	struct completion completion;
-	struct {
-		u8 data[ADS131E08_NUM_DATA_BYTES_MAX];
-		aligned_s64 ts;
-	} tmp_buf;
+	IIO_DECLARE_BUFFER_WITH_TS(__be32, tmp_buf, ADS131E08_MAX_CHANNELS);
 
 	u8 tx_buf[3] __aligned(IIO_DMA_MINALIGN);
 	/*
@@ -637,7 +634,7 @@ static irqreturn_t ads131e08_trigger_handler(int irq, void *private)
 
 	iio_for_each_active_channel(indio_dev, chn) {
 		src = st->rx_buf + ADS131E08_NUM_STATUS_BYTES + chn * num_bytes;
-		dest = st->tmp_buf.data + i * ADS131E08_NUM_STORAGE_BYTES;
+		dest = (u8 *)&st->tmp_buf[i];
 
 		/*
 		 * Tweak offset is 0:
@@ -664,7 +661,7 @@ static irqreturn_t ads131e08_trigger_handler(int irq, void *private)
 		i++;
 	}
 
-	iio_push_to_buffers_with_ts(indio_dev, &st->tmp_buf, sizeof(st->tmp_buf),
+	iio_push_to_buffers_with_ts(indio_dev, st->tmp_buf, sizeof(st->tmp_buf),
 				    iio_get_time_ns(indio_dev));
 
 out:

-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003049;
	b=ZOoboYogAYpERYg5wN8yS0tzvK/9PpUsbPwFDp9NYV9y43O6GEj/PYFneCypzgedH2WY
	 WW5HrsB9Ir0bIx9hnEdfMNo9mkKwQ6O2HWzWwLw4SQppwk/vR7lXlnfAPXg0WEZRt0wRE
	 /UJIjrRY3bI0V/zmezSs7XQvbVXsY+uj/Jk20KD6qQs2omwvnia72rb2uCQTRZeAFScbE
	 oE6mLbwps3OBzwtueanNwB45Iin9y3umXZUbkq9xBo7qrXkrHqfnrxBtomXd0BNb9Cvut
	 VAPAEStBrdwf0JmNE20MnF2o+tMoAv3erXeTSHMitutFo4bxaPmiT7QeCwbvS4AsteA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7OLUi1KMyrKciFGrQzhUeZ8Twrh+V7tJlgbYH/YByOo=;
	b=d8OyBf8kX9U3F0sBbvT3eB/jG1gu01+RKjYPCUJ/mPzGMHe8ccmW1Yb67eCbXzCN/qKl
	 W3cx+pWq/8D3YCgLBy2PdhToz4g2IwDbDR+jAlxx6Gs+kl7Meegz6682CbCov8nlarnX/
	 L9lpfhAmWPTQA1PR1Hzhf0AdkHDkExLPs1y36OQnBUiCkgCHcRGExwhUr7nFPkxeWTq+D
	 kLO2mVkasthXw9yQlYNFFNgkB21WXI4RmwfLfMmM6DWwEttl1Vf/l9TVDfcSbAKUDl0gN
	 5s/KUOky2C/W95X9OEKLYmSf3Uxpjocy5mU4bsFLQBUnYdMCfffjZOnPwawI34s2xGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bL5InLZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA06B606A32E;
	Fri, 11 Dec 2026 15:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bL5InLZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64D81F01564;
	Fri, 11 Dec 2026 15:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003049;
	bh=7OLUi1KMyrKciFGrQzhUeZ8Twrh+V7tJlgbYH/YByOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bL5InLZTDLJNPxk88zqk1V+uWiRuUF3Z6gPgUR6SlwH9m9bUMHOa+dMnK8NMiNhE+
	 p0hbnkcZx2BNDskoQZ8CoDrBVS5HiMJLBvS5CL3kJQdmj8Vd4CNtvE8vi/u0x1tZ0W
	 SkLeSGv5zolyWBh8CVtbVIwMreRyyh1yo/N57q/OqO9IJYzHUv7nz5C+oSzSz0g/8q
	 u41FyJH8SVaek6DVx/9ZD5G/svagt4AgReupAnj5kEka9dLQpwQTsiJLjoXn9F5D5M
	 Sm+ejs82nhP/viE32XmZsWdFNNrZ1HpSY7zRsl/4E8EhHIgdTBPy2WbUwYr3xICYB6
	 4YLAif9j/xcIA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 01/12] iio: proximity: hx9023s: Validate firmware size and register count bounds
Date: Fri, 11 Dec 2026 15:29:15 +0000
Message-ID: <20261211153035.4095032-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211153035.4095032-1-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hx9023s_send_cfg() reads header offsets and reg_count from the loaded
firmware blob and iterates reg_count register pairs in
hx9023s_bin_load() without validating fw->size against FW_DATA_OFFSET
or reg_count * 2.  A truncated or malformed firmware image causes
out-of-bounds slab reads.  In addition, returning early before
release_firmware() leaks the firmware struct.

Validate fw->size >= FW_DATA_OFFSET and reg_count * 2 <= fw_size -
FW_DATA_OFFSET, and move release_firmware(fw) into hx9023s_cfg_update()
so it always runs after hx9023s_send_cfg().

Fixes: e9ed97be4fcc ("iio: proximity: hx9023s: Added firmware file parsing functionality")
Closes: https://sashiko.dev/#/bug/linux-ad6e310c-4cd2-4af3-86df-fcd333ab1b2d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/proximity/hx9023s.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index 2a6da557f22e..4731d646c8e6 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -1031,6 +1031,9 @@ static int hx9023s_bin_load(struct hx9023s_data *data, struct hx9023s_bin *bin)
 
 static int hx9023s_send_cfg(const struct firmware *fw, struct hx9023s_data *data)
 {
+	if (fw->size < FW_DATA_OFFSET || fw->size > U16_MAX)
+		return -EINVAL;
+
 	struct hx9023s_bin *bin __free(kfree) =
 		kzalloc(fw->size + sizeof(*bin), GFP_KERNEL);
 	if (!bin)
@@ -1041,7 +1044,8 @@ static int hx9023s_send_cfg(const struct firmware *fw, struct hx9023s_data *data
 	bin->fw_ver = bin->data[FW_VER_OFFSET];
 	bin->reg_count = get_unaligned_le16(bin->data + FW_REG_CNT_OFFSET);
 
-	release_firmware(fw);
+	if ((size_t)bin->reg_count * 2 > bin->fw_size - FW_DATA_OFFSET)
+		return -EINVAL;
 
 	return hx9023s_bin_load(data, bin);
 }
@@ -1053,11 +1057,13 @@ static void hx9023s_cfg_update(const struct firmware *fw, void *context)
 	int ret;
 
 	if (!fw || !fw->data) {
+		release_firmware(fw);
 		dev_warn(dev, "No firmware\n");
 		goto no_fw;
 	}
 
 	ret = hx9023s_send_cfg(fw, data);
+	release_firmware(fw);
 	if (ret) {
 		dev_warn(dev, "Firmware update failed: %d\n", ret);
 		goto no_fw;
-- 
2.56.1.987.g2ec0ab4260-goog


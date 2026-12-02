Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242880;
	b=Ex/iF7aFLNlCkyLMBWiBHULCkR7ZANLTCUjRqiB9kN3vASqFxdiro+EyciEPUUZTBDh+
	 UHjSaiR+w952Hg16dRybKra1UlS+ki3Godh/EC4+OoadZ+mmZcz3a61HmH4WAtN6pBGyb
	 sim2WGWL9W9DRs7LkNTEB8V1VFItWXLvMkHA3QZUF3QpRmO0HciE1QwEuZX3tc7K9f7xt
	 3ghQ6mvE7d9Ayk7Ag6UXg2/XWw1RpgiZ3FZUAaEpvPeosaMcYD6K7UASqD++duPzmZkVn
	 ZzmfIJkP3a3kciB0iJte1//mzYbxqCtD6NBJaKMDBiFSpmARspiowLV8jtQJ4DIVaNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fCb0iR/fGvJzehLoskiknZvHXT9CqkMoH1Gqvdf6fDE=;
	b=Z8g5WlYBaJ/h9LdltX8aKZtudobFECqUVZrSCdnR4OTnxtrIBNemKZ5GF0YK6L9rJhL5
	 boMZyERnyqoxUaUKokJEKym7lmoXjY0Jhu9wFYEoG+y+Edte8ySywYpZPdnFNwGNGUmEF
	 y0vIEQrt99OldzvDIxbzjcXNacU9+eFTIZA8slznfLDf6PJb26xiU1sJfJBoFS3M+wM8f
	 EZ+M7AiATKYzBFsQ2XcM7OO1NN8s2uqWXlDGtnR4S0KENyX/XypONKeO45XYlLgBUDCzR
	 K39wJQ9haORLrSNSnTyZ7+XELHlpP78JeG3uI+Xpy0UspUYNBegJ3vzbdLfGKbZ+Pnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFG2MVhQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CD8606A330;
	Wed,  2 Dec 2026 20:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFG2MVhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B98911F00896;
	Wed,  2 Dec 2026 20:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796242880;
	bh=fCb0iR/fGvJzehLoskiknZvHXT9CqkMoH1Gqvdf6fDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XFG2MVhQhouv8XYVq9+Qyg7vRUAIcMCfR3pWOCmzce0FmgEXGIKgLhGy2dc53cD52
	 xmQh58QU6pmzpSQljNYbzDdZwmv1qVIgcXkcFkjGaLiJJS0IhlfvOUjhY7s07eb25+
	 H2Z48FExNXkYkwEvoXozoJPWiftmNQC7hmwXwUPmFiuYPgqzQ2kvfZRcTW6r3K+I1S
	 efNQU+/JeMFCc+1chLot1GLUYbfQfHdvSg2QhEVhXSBaUI96a26bVSROmHz2OFtBAi
	 k1Qa6XQBVG1SwiPgkl2ghpFZl1VWr/6u4pJtK16ygAkWwvaZ23k0WNK1r6GkFelEQX
	 dmCv+hkhTdu0g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-iio@vger.kernel.org
Subject: [PATCH v3 2/3] iio: adc: qcom-spmi-adc5-gen3: Reject empty reg property in probe
Date: Wed,  2 Dec 2026 20:21:11 +0000
Message-ID: <d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796242847.git.lee@kernel.org>
References: <cover.1796242847.git.lee@kernel.org>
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
Content-Transfer-Encoding: 8bit

If a firmware node supplies an empty reg property,
device_property_count_u32() returns 0, which passes the negative error
check in adc5_gen3_probe() and leaves num_sdams set to 0.  Subsequent
zero-length allocations return ZERO_SIZE_PTR, which is then dereferenced
when requesting the VADC SDAM interrupt, and num_sdams * 8 - 1 wraps in
unsigned comparisons when counting TM channels.

Return -ENOENT when device_property_count_u32() reports zero elements.

Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
Closes: https://sashiko.dev/#/bug/linux-d8ad5868-82f5-4c97-bc67-84ceebb10a1a
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - No changes

v1 => v2:
 - Return -ENOENT instead of -EINVAL when reg is empty (Andy)

Cc: "Nuno Sá" <nuno.sa@analog.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: David Lechner <dlechner@baylibre.com>
Cc: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: Jonathan Cameron <jic23@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-iio@vger.kernel.org

 drivers/iio/adc/qcom-spmi-adc5-gen3.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index a9d3f93af6ac..4c1235de3fe1 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -735,6 +735,8 @@ static int adc5_gen3_probe(struct platform_device *pdev)
 	ret = device_property_count_u32(dev, "reg");
 	if (ret < 0)
 		return ret;
+	if (!ret)
+		return -ENOENT;
 
 	adc->dev_data.num_sdams = ret;
 
-- 
2.56.1.911.g883d8bcb20-goog


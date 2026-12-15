Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797320558;
	b=h0PKzlS/cBY+FxdKzYDtR4EusjfXDu8jW85XBoXVLBglAhwpBL/MROqDNeufVJQDSw1B
	 NLx72TRJjqjHOK1kreZJYCaZHx6yLE37T7dClybAFRVpHDVN87RQgHxwlEcf12efybWH5
	 8uePB6YyPpBSOWOlKGegQfrIcxeCmr3As1tIIAtUW62ojYpHqSh5HcVoFKyiWjs+GQdnt
	 hrUMg6PwDnDZa2FJU6+1YWHiuSH/XR7NMXyzDn+q/0v/NXnmAmh8O6oJx2A6q+/SZ3KkO
	 WfBha6T9/34hU0Advp8SySwjb1KOVLyB9qfA34PCc2nN6nMz6cBgYQ+EUtr8xP8+LTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320558;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M90SZF8curWU8vTILVYq+VRsyTTPkLYcXwvmEcFPIcE=;
	b=mBfRfPM5YrkOKUTgQo5cCdGUIMPx23i1sj/cSYWQ/trtVCVifZDHyQ5rbvzBRcaoGRRZ
	 En39XnRkYTrCu2fLNnSd9YfdiyPJDCrm409/WZ/c1nMrfYBlLV4pO+K6GN77gAAeq6AZr
	 oJJRHAjPQEnsgjlySBYQifTZmkcUJnLynOcIVVcbghzFAUSb6Ek9A4FEO133JwViiPDzu
	 9SogsFY0AZhnj82GQ+yWvh32sDMt2ALHfm2Gx5RTA9VFITHQcCpGUABcnMfVTM7Lg3Tgs
	 No3EzbcDWuFW/lsLKrVzJOqcq/+L2SzG3I8Bn+tI71W7Jp/HQXP3BZeFv7fyds0kkqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Aq8sn/de";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCA0606A31D;
	Tue, 15 Dec 2026 07:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aq8sn/de
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797320557;
	b=Vjr1WazAlYIVq4noWuF5bN8VlijzC9vnEdc6Wo0lYrR9DXqMZ1CYNhuoXpJeGKASOoYD
	 6avXuQABr7xTmQVVDPx+G4keLzULRh7eMp/jxaOo49CITP+Qkdq2RXJgRXS4Xz7Tc4U2R
	 eN6ew37cD++yrQsnyxcNnuDMcycMTZKDwG1h/3uTfAz61e25Oi5BunxPNgSP0hxq5I3bl
	 2l6c4KLQuDXQ3Ia0FBXSuuhJwvOqbHrkWp9Ev262WP/Q8lDSdymGxbLUHshz9Rr3fldjd
	 72uTcDoouNfzd171DFlt/nKo70mBGJon6rCFjyOwuUXdMH7GRrVDSZUfXUpzGNvQHJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797320557;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M90SZF8curWU8vTILVYq+VRsyTTPkLYcXwvmEcFPIcE=;
	b=aKQDx5kO62Go8iiUCaTvRmoNY4SWDHjl7vC53Uw8UOG6x2hgByztVi6nZ7H74zcFbwM1
	 G7NcDxdjN9/NIubZbCx3Sp3+bn1b/A5iqr3Cotv19Dyq/YQ8ZaFqqfF34FnK/iOtPA+ml
	 nE/koxRPgkmYNP8+QcS41+Z+wbQv3MMCcJWhyBJwyHUzNQl6m+j8vvDtT+KoOgygdSQ2H
	 yUXjDsdt6sEYlZ9tgZQNFYSULilZxLnzHul/Qdz8tR8BI6hY1QEU2eJPFfkEn359Ew75s
	 XgcSHCazIyUDCVQbYsqM6O6No1p0czOm/X6o3KVlbJSMKclFWFODQnBN1crCU6c8fJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 104E91F00936;
	Tue, 15 Dec 2026 07:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797320557;
	bh=M90SZF8curWU8vTILVYq+VRsyTTPkLYcXwvmEcFPIcE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Aq8sn/deHYBC0n2ywRnYrrD8b94iA28zWvSzZnoYKPvDmTTB5oE3rOj/Gti6U69DZ
	 PNypVJPTe34w7F3Ej8xkj2bI3JcuY4LNYtapy+Xd9xf9Sj3TLyHhT275bh8XzakOLw
	 teuvQWFAQqY/MtN5k/dcZnosgjBOEOyMiCExZNsGU4URyyQ0VFXK+B6VvH6OR1sinQ
	 JomatHKCwC0h+0l3F1CEkU9cI94NOqQJ99sFzvtZ86Qqn+ph0QJRFvVyGXXCitUPX4
	 ZDirPBJVVs/5Y+mKPBrFxK6UEjbD3OcMAlDta6G6XZun7GIYzMJdzcyBiVUkiCPDaH
	 Rn5DQLu6w9TsQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5CFF85401E;
	Tue, 15 Dec 2026 07:42:36 +0000 (UTC)
From: =?utf-8?q?Jessica_H=C3=B6ck_via_B4_Relay?= <devnull+thedirtypanda001.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 08:42:02 +0100
Subject: [PATCH] staging: iio: adt7316: rename CamelCase show and store
 functions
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
Message-Id: <20261215-kernel-fix-camel-case-show-iio-adt7316-v1-1-3bb2b4096f7c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAEnvIGsC/yWNSw7CMAwFr1J5jSWS0BS4CmJhUkPNJ0Fx+UhV7
 46B3ZvFm5lAuQorbJsJKj9FpWQDt2ggDZRPjNIbg1/66Lxr8cI18xWP8sZEN1uJlFGH8kKRgtS
 PXXAR/Zq47VY+hk0Ak90r2+UX2u3/rI/DmdP4tcM8fwBcs4QdigAAAA==
X-Change-ID: 20261215-kernel-fix-camel-case-show-iio-adt7316-28ae57426393
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux@analog.com, linux-iio@vger.kernel.org, 
 linux-staging@lists.linux.dev, 
 =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797320555; l=6087;
 i=thedirtypanda001@gmail.com; h=from:subject:message-id;
 bh=pKnAUXWHFa7I6z/EUHKoffugI7jCVK+cXsG4QK+k3Pk=;
 b=xJ+wUNVxsa/ysMqM0iDK0YOtUz4asbW3wfAWPGWYqWeQ3rtsJdWoaIP/czXsMR+vQoH/5g5hh
 uM1LipsP4WyAOvMLhHYJZZ8Rt0/IHLj/Z1j1ALCFdJ5LWp7MPgx0hYU
X-Developer-Key: i=thedirtypanda001@gmail.com; a=ed25519;
 pk=r3RWSQDcZ1ZPSZzOZaryoWMxxfJPBDViV6zfaRNeO6Q=
X-Endpoint-Received: by B4 Relay for thedirtypanda001@gmail.com/default
 with auth_id=1840
X-Original-From: =?utf-8?q?Jessica_H=C3=B6ck?= <thedirtypanda001@gmail.com>
Reply-To: thedirtypanda001@gmail.com
Content-Transfer-Encoding: 8bit

From: Jessica Höck <thedirtypanda001@gmail.com>

Rename the internal sysfs show and store callback functions from
CamelCase to snake_case to comply with the Linux kernel coding style and
fix checkpatch.pl CamelCase checks. Keep the sysfs attribute names
unchanged to preserve the existing userspace ABI.

Signed-off-by: Jessica Höck <thedirtypanda001@gmail.com>
---
 drivers/staging/iio/addac/adt7316.c | 40 ++++++++++++++++++-------------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/drivers/staging/iio/addac/adt7316.c b/drivers/staging/iio/addac/adt7316.c
index 20f6052cc7fb..2679c7b93273 100644
--- a/drivers/staging/iio/addac/adt7316.c
+++ b/drivers/staging/iio/addac/adt7316.c
@@ -663,7 +663,7 @@ static IIO_DEVICE_ATTR(da_high_resolution, 0644,
 		adt7316_store_da_high_resolution,
 		0);
 
-static ssize_t adt7316_show_AIN_internal_Vref(struct device *dev,
+static ssize_t adt7316_show_ain_internal_vref(struct device *dev,
 					      struct device_attribute *attr,
 					      char *buf)
 {
@@ -677,7 +677,7 @@ static ssize_t adt7316_show_AIN_internal_Vref(struct device *dev,
 		!!(chip->config3 & ADT7516_AIN_IN_VREF));
 }
 
-static ssize_t adt7316_store_AIN_internal_Vref(struct device *dev,
+static ssize_t adt7316_store_ain_internal_vref(struct device *dev,
 					       struct device_attribute *attr,
 					       const char *buf,
 					       size_t len)
@@ -705,8 +705,8 @@ static ssize_t adt7316_store_AIN_internal_Vref(struct device *dev,
 }
 
 static IIO_DEVICE_ATTR(AIN_internal_Vref, 0644,
-		adt7316_show_AIN_internal_Vref,
-		adt7316_store_AIN_internal_Vref,
+		adt7316_show_ain_internal_vref,
+		adt7316_store_ain_internal_vref,
 		0);
 
 static ssize_t adt7316_show_enable_prop_DACA(struct device *dev,
@@ -787,7 +787,7 @@ static IIO_DEVICE_ATTR(enable_proportion_DACB, 0644,
 		       adt7316_store_enable_prop_DACB,
 		       0);
 
-static ssize_t adt7316_show_DAC_2Vref_ch_mask(struct device *dev,
+static ssize_t adt7316_show_dac_2vref_ch_mask(struct device *dev,
 					      struct device_attribute *attr,
 					      char *buf)
 {
@@ -798,7 +798,7 @@ static ssize_t adt7316_show_DAC_2Vref_ch_mask(struct device *dev,
 		chip->dac_config & ADT7316_DA_2VREF_CH_MASK);
 }
 
-static ssize_t adt7316_store_DAC_2Vref_ch_mask(struct device *dev,
+static ssize_t adt7316_store_dac_2vref_ch_mask(struct device *dev,
 					       struct device_attribute *attr,
 					       const char *buf,
 					       size_t len)
@@ -826,8 +826,8 @@ static ssize_t adt7316_store_DAC_2Vref_ch_mask(struct device *dev,
 }
 
 static IIO_DEVICE_ATTR(DAC_2Vref_channels_mask, 0644,
-		       adt7316_show_DAC_2Vref_ch_mask,
-		       adt7316_store_DAC_2Vref_ch_mask,
+		       adt7316_show_dac_2vref_ch_mask,
+		       adt7316_store_dac_2vref_ch_mask,
 		       0);
 
 static ssize_t adt7316_show_DAC_update_mode(struct device *dev,
@@ -948,7 +948,7 @@ static IIO_DEVICE_ATTR(update_DAC, 0644,
 		       adt7316_store_update_DAC,
 		       0);
 
-static ssize_t adt7316_show_DA_AB_Vref_bypass(struct device *dev,
+static ssize_t adt7316_show_da_ab_vref_bypass(struct device *dev,
 					      struct device_attribute *attr,
 					      char *buf)
 {
@@ -959,7 +959,7 @@ static ssize_t adt7316_show_DA_AB_Vref_bypass(struct device *dev,
 		!!(chip->dac_config & ADT7316_VREF_BYPASS_DAC_AB));
 }
 
-static ssize_t adt7316_store_DA_AB_Vref_bypass(struct device *dev,
+static ssize_t adt7316_store_da_ab_vref_bypass(struct device *dev,
 					       struct device_attribute *attr,
 					       const char *buf,
 					       size_t len)
@@ -983,11 +983,11 @@ static ssize_t adt7316_store_DA_AB_Vref_bypass(struct device *dev,
 }
 
 static IIO_DEVICE_ATTR(DA_AB_Vref_bypass, 0644,
-		       adt7316_show_DA_AB_Vref_bypass,
-		       adt7316_store_DA_AB_Vref_bypass,
+		       adt7316_show_da_ab_vref_bypass,
+		       adt7316_store_da_ab_vref_bypass,
 		       0);
 
-static ssize_t adt7316_show_DA_CD_Vref_bypass(struct device *dev,
+static ssize_t adt7316_show_da_cd_vref_bypass(struct device *dev,
 					      struct device_attribute *attr,
 					      char *buf)
 {
@@ -998,7 +998,7 @@ static ssize_t adt7316_show_DA_CD_Vref_bypass(struct device *dev,
 		!!(chip->dac_config & ADT7316_VREF_BYPASS_DAC_CD));
 }
 
-static ssize_t adt7316_store_DA_CD_Vref_bypass(struct device *dev,
+static ssize_t adt7316_store_da_cd_vref_bypass(struct device *dev,
 					       struct device_attribute *attr,
 					       const char *buf,
 					       size_t len)
@@ -1022,11 +1022,11 @@ static ssize_t adt7316_store_DA_CD_Vref_bypass(struct device *dev,
 }
 
 static IIO_DEVICE_ATTR(DA_CD_Vref_bypass, 0644,
-		       adt7316_show_DA_CD_Vref_bypass,
-		       adt7316_store_DA_CD_Vref_bypass,
+		       adt7316_show_da_cd_vref_bypass,
+		       adt7316_store_da_cd_vref_bypass,
 		       0);
 
-static ssize_t adt7316_show_DAC_internal_Vref(struct device *dev,
+static ssize_t adt7316_show_dac_internal_vref(struct device *dev,
 					      struct device_attribute *attr,
 					      char *buf)
 {
@@ -1041,7 +1041,7 @@ static ssize_t adt7316_show_DAC_internal_Vref(struct device *dev,
 		       !!(chip->ldac_config & ADT7316_DAC_IN_VREF));
 }
 
-static ssize_t adt7316_store_DAC_internal_Vref(struct device *dev,
+static ssize_t adt7316_store_dac_internal_vref(struct device *dev,
 					       struct device_attribute *attr,
 					       const char *buf,
 					       size_t len)
@@ -1083,8 +1083,8 @@ static ssize_t adt7316_store_DAC_internal_Vref(struct device *dev,
 }
 
 static IIO_DEVICE_ATTR(DAC_internal_Vref, 0644,
-		       adt7316_show_DAC_internal_Vref,
-		       adt7316_store_DAC_internal_Vref,
+		       adt7316_show_dac_internal_vref,
+		       adt7316_store_dac_internal_vref,
 		       0);
 
 static ssize_t adt7316_show_ad(struct adt7316_chip_info *chip,

---
base-commit: 75ac49dbd67ae4054bc6e9ec7174b1fa9f0372b2
change-id: 20261215-kernel-fix-camel-case-show-iio-adt7316-28ae57426393

Best regards,
--  
Jessica Höck <thedirtypanda001@gmail.com>



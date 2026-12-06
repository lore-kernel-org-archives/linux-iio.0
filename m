Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573250;
	b=fROJmve2MXD9ILSh1I1FhuRt+3m7jwyY18VGI8lv0raxtYpIh/gFlmd2rRB7aWybuaAf
	 hRKuNhkmB98LQMZoLZK/VRkhiCKTpDEHJQCvLuXywy1qYnr3bXbiFAQ3Wjer4tMrwiLZw
	 AnIu/wkY8V2/fqIkTuoPc0NmBu0RzGuP2Uyaucps9TvoQpA/YqshA1yVrSSOXS0VClZec
	 SK01LkZkU8N58BUA5ScvQqxcK8c9OlUe5gU68tnjKbT0pLPIjMgEmAkkYFyCiaUztpNyT
	 gMemHH4JOWZZdwMHXTOK86/ADB4E9oKT0Br3fIV8DrTaBTsodxaQ6JTVHOxNWoCUF+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
	b=Wz9Y7QWSiS1OBAmzDqH64G6DIyKVfFwubRSkw/XcBlh+FBSmXxFSkvxf87tTXYC4e0z/
	 wxSNmQXgfiwvtwLme895OylSboZy2U/WGXDbQEX9IxoSfhhRJh3yvE3LBfsjDf89oSqJH
	 7wTNOLp12bAFsDCe/eTuJ7QhKJL6TNEVdQHtZ4rCFKDHJuRY0Jw8Rac2OhvP4NPsekLgf
	 +vNzJflEITIMV2CT9VhWgkVHwD1MpKePtsWp+dDl+9wJMvjXvTeqK3PAky7q6bOb9i0Q3
	 tsfFlGXtpsRYRzWeG28K8zdUWxoluJyLwNnQJ3dTVjx7N4oIiVKLiVsNXnGUvYp0Oew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtIak7dW;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B20F606A321
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B20F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtIak7dW
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so2509146c88.0
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573249; x=1797178049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
        b=LtIak7dW6EOH9XwqTi+OxDe770OWByjKZWsEv5yhf3Gv5pUFWpz50rdwTlQHbo8XQj
         chaRvIuiHfNbj1+mcdlUcAnm5Jfv0WK0DZzOXhU/zOika3S47El+nUm1IcWcunKPub8G
         aijAa/zsj6VFaCHWfFWY+ljI0ZGYnHbz+nVoTraGZUgYV+a3lcfzf1JE4YniJRSBC4LT
         luC1SLf2hM6ULktB+kLvhck05LjZQBWH2ozuisc73y4SlJD2vp4OrviXSE/kCNULTe7F
         SzKlSByKAXkKIzKxJ3nufPcjvkNYcMFCYMKRzZeu4GgSf0oWmqtJbCt9NobRRUeN5MXU
         nldQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573249; x=1797178049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
        b=X1Kf5tqDWp/MvIUtVLoKYvWA7DOmbcyKoeDh7gyt6lKV4qh1q7s6eKRegKWTKNjFbB
         +J8vFVNFWjMnT9KDLNgYZg9/nB60IPDmh+2eb16bnLB6cCFMprC+Lmwbi1ts+BitMcjh
         97v6x1JersRy9nNM6jGy/S/5YUmnBsOpBhLhgi3GdjYIOBwJ09v3FeCvlx/HCMZz2ooZ
         FGMgeOTPXo5mAYL9SgzQyuu/fTiAeLSwf3Oxo6SPPsW7TWyT8xswp0Ah92ko34TjhJVs
         WWu6+ND/55nz+TNvELXVC+fHtXmX2zVg3F10OPQgHZ4zRwwVnAE9tY66XFhU9NygfERb
         6hvg==
X-Forwarded-Encrypted: i=1; AL+hErG3C0yiRJwitNP+ZrupyUNtTyUX2k/Rlc1ydbrC4m0pxd7ypTUwar0E5DguN1rferdd8CmWdZzFMuE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xqJjKG4bVqVUKEJSyL98knKfsvz15M5Wz/dMjJqdmr/GyV7Nn
	aeKa+DcZYyrTAXmdvEGqixvV4R0/wMAg8n7B1kXGkwdde4GnuzoJnDau
X-Gm-Gg: AZFdTZd9BeWpO5FOgjCXacqvyG96i/sXsltt7SeOlzoczNfSxL2om/zSO16SQlmg6jU
	KoBA18vnOC5hxS3EMEdygXlC8QmubkM4UswwmLB9X3dcJ3ClTp6rOLtMNpprREUlnD+AT5uwi7g
	3cXhtpVxaNHmmAQ4jGw0pGol25hQtsanNVzP3la5U2Vm0jg3H15rc8MdarlycqnX1xUdnbKIni/
	OkjvXKYNWNgM39g0h0MzpMCNIDnq6P2Gg/1fVIuKQomM2jkG0StcJN+cSvugwvCAzxjZeutPWQm
	ItjiurzJ8yUswho7MyF6kgRLYD+c+W0tcx/P9eerKB1OLkxblot+Pcu05WqG3D/hItZuU7LRAUY
	py8C8xw0a0qyhneK5n8poU/2NgdilsPt80aDK0IrjmHV794+SXu5xfqfPeihJ/agUcVbLMD8FRY
	cR8kOaF2oTZw8iQXrOxcAox++qiHi1V7ttmPIlG/Qm7nGNoWreNIQiPz3cP1l1YtyRppj2XInlk
	SGdWXHElH8n6d427rgo3UPeg6TusMw0dvGYfdRFZNCrPrOcFHOTlG7msIChi6nlSEirQupPeAXa
	eHBXIJijm4axP4kJms+bFMKZia3s35wuSNPtCUIXX7qSeYee5oPlljN4tUgtHP6ECpQvq+JhcVD
	jM9k6KPju1dF+yzlLhBctVjNGbRp034l1AkeBtyIIczUV8J8u1rAh5fhIHp8hN24/CMRdRZHiCN
	OZs91yof0KKIL+0+bPyIxBxL+punuAOw9VOROQkUtyhw==
X-Received: by 2002:a05:7022:281:10b0:1b5:888a:a1a7 with SMTP id a92af1059eb24-1b5d7104e7bmr7699553c88.19.1796573248947;
        Sun, 06 Dec 2026 08:07:28 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm30491798c88.8.2026.12.06.08.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:07:28 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] iio: proximity: sx9310: reject fractional event values
Date: Sun,  6 Dec 2026 21:37:16 +0530
Message-ID: <20261206160718.219937-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206160718.219937-1-kapoorarnav43@gmail.com>
References: <20261206160718.219937-1-kapoorarnav43@gmail.com>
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

sx9310_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: ad2b473e2ba3 ("iio: sx9310: Support setting proximity thresholds")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9310.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9310.c b/drivers/iio/proximity/sx9310.c
index 0f7e46ec40a5..ac02cd261328 100644
--- a/drivers/iio/proximity/sx9310.c
+++ b/drivers/iio/proximity/sx9310.c
@@ -621,6 +621,10 @@ static int sx9310_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9310_write_thresh(data, chan, val);
-- 
2.53.0


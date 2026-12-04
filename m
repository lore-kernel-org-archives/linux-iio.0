Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401367;
	b=ZlzfRUXFB3oJjWJNspJcflynkJJZb/f1vaIty2M/ZnrarllBQlm+LvAkSsW1oFN2BK40
	 NoyXEZGCOaOmKRffhO40sGBCbshQhc23Z+G6fo/ALPMPdKj1mldWFPkDoaWLbGkc+40Yc
	 SJ+mYgj/TMHoeVCX870z7mk7XG36z/InbDnff66POMhBj7IQrIQmBF334S7LXNE5N5Gb+
	 1M4ijym9UPOxPUtWXaQL7Pc9IKDzo3ezaNln8yKKiF/O08FcvPAuxJj0pBj7PyD0HW+rr
	 D4DG+uVC4OIGm6cYiKbI5peDrG+NM1LDW9JAoPP3vmQEH98IZLA35hrokbf2oqE1ZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X1Hzhs8fYb1fQ1oUlgenfJRROOf7RMffeqTjveqBOaI=;
	b=WQyCoRRg/pIS8EK7YXWyEdn1eYvKIznWGyVMJ1nzMWdnjzZJs4lCeoluyUnlpAQ0ClH9
	 GR8DSOCCXv/DTj6PEi7BBpC7TYASpZOnnMF6MSSPcdzJ7w6+KptyXKbpqKXmdYW9Bvj1/
	 S/BSlnhvPs1dI6rEbje30N33vRMPHUSItTzBIuNXB2WCk7aSR1Pye7cxvq7xkqrsGP0MY
	 5X57mIv2F6qhWHG6Nyc+qXUdjw097eUfxI3lXfJLJa3FnMFyvXjvAUfZ3swTMmQNsO/fw
	 4jGXtxJm5O2jTWkpDZvw/KXcof0rvuqRejsLBBTxpHORunOdNwd0b/+Zp2o9KHvxrTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9wN9+3R;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C121606A334
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C121606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9wN9+3R
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so1490438c88.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401366; x=1797006166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1Hzhs8fYb1fQ1oUlgenfJRROOf7RMffeqTjveqBOaI=;
        b=q9wN9+3RnoRD/lFfjbjApjLGSiNZvLNgfe5QcCIt5V3YbvJJFx1AtlvHnr4AkZrluE
         914QEYz0bSAA6+bw6ay1o20Sh/OEmhlqfZ8RALIrAmUuXTuONnHDAgsZRzcJm5jUxAIA
         utuGGQn8BEZcpzDZIPMwZABIRyIHKYSmxJ5G7Scir1AkhYRiv1tfWJPJeXfnaruz3dxx
         Uqkc8dcO42OZaDqME+QkP47N0K9vYGApeEyWAt700X4ANVrh6YA1VmqMMxQdLg8NiZop
         i4d9hO9rnEhUhMhpCD3x0FjNzFF0GJeLymCMfZQ9vyyAIDrq+YhSKLY+/NnUuOVIeQx6
         tLnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401366; x=1797006166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1Hzhs8fYb1fQ1oUlgenfJRROOf7RMffeqTjveqBOaI=;
        b=qr3QeutiBhraW1k88bq+AwPHkzsKl/CKHNo3ZFFzWNlmiSu2UaFOTiv9KfhmYu+J0J
         A8/ljHuJ17W9RGwtef96drAWqLy4mLi2q+hWfbfpYxe6xatIox+KoK1XKwg6aWFAI+dT
         Ix7RXdXCKy8/Tb3oaBnscj135X90Mfor2mOx/7ESsuxaYB4R3S5NIVy1cyAgohbKI8L1
         JP4M2fDn9Na1+QxCqUmhC8gBQp/0oGaMqQUEiOuCfp2ux2XalchRGzPgxY90F1Kl0r8s
         kbsw9LXeK1/jkCDiBIlwp+5xwulV09Pqr3hIVOYmHdjXoKQVGi2SZJpNLp+rCxGRcgda
         cb7w==
X-Forwarded-Encrypted: i=1; AL+hErEghi4X2O/KWehQz4k4qwWcsWZ1iOGQY2HWXJ//EX3qkkrPq7qsaXfWhE0E/2mUNHr6CR+UYtxj6ns=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxaaiX7fUP4S+TZkWOwp9KhnKD4lWLBGNi3505VLe3n/kyh4+/
	O3k6jEovlHs0avp6vToBeig8FvTShCw/nB5RssJiTXIWmtJCKcvT/t6V
X-Gm-Gg: AZFdTZc+t4c3ztlJ9iRgMIYLsxBacn3kNMeFG2nZUx0cJdhRydOk5kt/f6pgi3mF8ZP
	RYqTGODH7wDY8ujCuqbMwyUyIf4M4txbF0ab3Wf9wMcowY6B7RJoZQQq5vKy3BlFQFPzcIMj25a
	RHGkmxZqOvOx6SyYb3dFv3osr8dQv5kgEv7H6nZjlSDSCykIzyCYKiorhh7K7yQpW9ded7sFSAQ
	IDi1I94DTuywxeL85wGSBoEAgfQz9K/mSK1A9/GkxxwtZzHbSRWmvGs2VmGsvtf/+dO/IG0cq6i
	O6B+FjXDXUX0+yRqOxX5j+M8SnhhvI33lmbOJcj48SJGiz49Uj1SW7ClcczL7jgwVKZ5U9USajm
	x+EcRD6VucRgQRyJbo0RO27NmO7RF/uja/Z0uhllZls0865/iUHck1ZPWA227WmxxkHgFebRgZ0
	vMtPE/AxHekffu+H4Fbp3f5HhmuY/md5U+uwiQyX5nPFpf3h5mPui3TcNihOBBAXxR8NnD9rpeQ
	3zosvpPNheEEpiDTgfEDGfEkEGZYLfUW8PN5YqffoltpxN1ehgpupucDwx0NdFvpLY4DmxE7UCQ
	f/DSaFO3jqfKWDcdGo7o6widlAYBuiHHvEcBoaV7ZiWmWNVfsGzWlALiW28ZRUP3RUM+0kt+3mH
	gxSXi751yKwsXdgGjjXiwdA7NVVp3wFsI14yokVe9zCZZjzyG5fn2ES/y1Z1MmiYcn7xYedNR2Z
	GJOAPppecu/WpjscFwWNIDIW1VWqSG8Xh3zg/H5MrXrA==
X-Received: by 2002:a05:693c:8211:b0:386:b823:d6c0 with SMTP id 5a478bee46e88-38751fbefccmr2310601eec.4.1796401366114;
        Fri, 04 Dec 2026 08:22:46 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:45 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4 3/6] iio: proximity: sx9324: reject negative hysteresis values
Date: Fri,  4 Dec 2026 21:52:16 +0530
Message-ID: <20261204162221.923093-4-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

sx9324_write_hysteresis() copies the value into an unsigned int before
comparing it with the threshold, so a negative value becomes a large
one, passes the "val >= pthresh >> 2" check and sets the largest
hysteresis instead of being rejected. The comparison is done in
unsigned int, so this happens on both 32-bit and 64-bit architectures.

Return -EINVAL for negative values, before converting them.

Fixes: 4c18a890dff8 ("iio:proximity:sx9324: Add SX9324 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 3f2f15d237e9..ef217f055472 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -646,9 +646,14 @@ static int sx9324_write_thresh(struct sx_common_data *data,
 static int sx9324_write_hysteresis(struct sx_common_data *data,
 				   const struct iio_chan_spec *chan, int _val)
 {
-	unsigned int hyst, val = _val;
+	unsigned int hyst, val;
 	int ret, pthresh;
 
+	if (_val < 0)
+		return -EINVAL;
+
+	val = _val;
+
 	ret = sx9324_read_thresh(data, chan, &pthresh);
 	if (ret < 0)
 		return ret;
-- 
2.53.0


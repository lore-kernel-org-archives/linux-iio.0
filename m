Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888249;
	b=LrSbySyVAs0IHtaTVK4gMgeWR3VocJyHtK8+fdi8QpilsBAi2a6XnfltV+65+/H6ZbCl
	 ol74GnAan+vMrXLoji47zQ9HH0jys9icRGQYbdOr+7TUqQ+aSibtXe79cUwEdlci7cNi4
	 ZJP7UPv/MYZlPAr0t6VLPHeJvUZEIBob0ofEMiaGJm2UVOGKuOBN/Z/Vv5wnRTL0ZeEbf
	 g0ASoRKexxrUnZ0bm+bU9OV7BYbnrXDtkvY9YqoZ/bGRCKWhmTzvSWPA/BasRqpTNFhrX
	 dEZRB7eLwxxVwDn12IllwKWMSDMhYptcljq5AnhfVkw0bcnbni4JgppNWcyett7gMiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=qItyObvqG+2qOo0EuXRvFVOdI3ynK8ITDpnZrDX6zyo=;
	b=kZuxlh4M+GiJNyKukDATBKzLBW5jboLNcG5ccm/q32upge0lHevuOWdsxAfIPmOdKBZq
	 Hs4l/SqveVZKdMlffhWfYjc3N/LbyHp+1XdkvXPo5TN0qHPEOdatfiiZiZZyjlbV7A60/
	 frG+JIcW/NKdjSCwoBd1x6oAT2qfmV0fgZMfaeiHZpl6rQmE7V4ZocnoOG3WLHLefOaCX
	 PlZZSqnFzR7PtQOLIOocxdD9VHFBmTIXRhqGKL/DsJ7F/9UP08N3kv6V1vjhqtbKpVM90
	 q9Rxhlbc3s6pA7fGGBNTwhn7Xpanp/rxsOyEd9zzoqemEcbq30rzd00mtxW+aOt0XJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhuZnLgI;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5950606A32F
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5950606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FhuZnLgI
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f052ae3c86so10772825ad.1
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 23:37:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888248; x=1797493048; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qItyObvqG+2qOo0EuXRvFVOdI3ynK8ITDpnZrDX6zyo=;
        b=FhuZnLgIE8pda22VGusJQt1VbHfMD+MdMornzp8Wh9u+/y3ezexIzyjZ8v4A4IkBSV
         pgTpy//eUdUWaNMTQvlm5cvOrR/5r9mTxrFPL1NZ1byupmm5RoduHKc+eMNg6qmF6ISw
         WmcMk44voWE79bMEO1v3EeP2m0WJyKEmqvDTv4wWcZudONSl9jxLUcbwi1wVJK6/jkxh
         9LRj6mQ4NBMvQzBnCDSjv7LrJWHTIZLYZR7c2zqTm1U6h4H5FxEiluRkhpiW/5/9w4Jc
         dVfEP2W6Ucsd0tRSyn2J91lRbT2Q+w9ttzu2LmnwR4wOD3cOvuzatPe/5NVV++B7hesE
         p8eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888248; x=1797493048;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qItyObvqG+2qOo0EuXRvFVOdI3ynK8ITDpnZrDX6zyo=;
        b=FWwVC96YVlT+rZwXTrDE+a2Jj5knu5ysuLkApbMM/kNKk7iXkLzu4TiRt6Sr02mc34
         DBqDZZ/hJF8xYHPf6RkbSxu3KN0prFqG3ghpqD8UYQrL86xWKFlq/bFKweJGcpqUMMRQ
         DBGpMps6/YclJesDZjXgGYHxZgf836yFCmf4lvMocF0vtu4r4IG+24C1iSThtxBBgalX
         CmL911pdrnk2tStAqIrb8A1ENwLyD+JZEdDvZu7tgZuK4GmlsSsnZbXqF3zJsK5JeppG
         NSJcHAuKhnVu4JPzQHCHbFD0eXKuLElHsSJIF3P7PiYm6cMaZLRh/cJQqxXsIScGpVPE
         iWVg==
X-Gm-Message-State: AB4q+uGTe8DkfKw0n/PxNNBe5dRxJGJcn2z6sxfwd7j/AtidG61cy+7O
	POjpgoITdI55guVKLMPNvVgyQLfduJ48zzk8nT3tVbpM2QLPRMeHowmCiKUdfnULgls=
X-Gm-Gg: AZFdTZeNkXcbYfnPqvlksJ2l4QmrYzFei3HVOxD0mzSnWmdF9adthKRE222S5D3Od7J
	IKukuHD0gbBI9ZV3t0J4c7F+XD7FBk2DSYdQgR6CbNtlQ7ASaciKMF0zaei7ZgjbxuELB0BEpeC
	onln7f5yps6ep0tmViLPt4mCGO5S34PmhZnt6UmaOuj8VL3HtpeHO/P0u5BrBKwMFUmESDATX6f
	xOOllytAUXXUeQ5xQ6Oj3Y0ClEBbzHl+RF3OgxECvZmWVVHp2pY/IIjxq4K2cC6PeK24z3GZPOQ
	I8rc3spomCHV9VCBWfosFVWNqaa2H19dqfrhtNdTPHZLM5bc7+eJiCdWuZWlyYElnKHja4Vp08o
	c1+gdM73ZUxz78qCvOn/eGsgaqVYnyfTHiJAK5+ZcjbhuhdO6C/12z2mfOhcXPGPydR/pcTlgsN
	ECFWfR+c6Q+EIqhoUTur0mM0HyAytyVGLwDjtHDDV0MBou8K+0cUkkl44Lk/CDyiXsW0HcInnlg
	xylVGs2DVpM6lAP+Y/ljY02NbbU9MU1zuKleP7w48GyUXLNzDHltwFB1l6oLBXDVNxCJClByYQM
	UmR/3dx3a5aUKtdGPnFMHh20XS9ThVEnsHSiCY9u3qlNrupEc8Ihfb0IwW8mbYa12hBqCMHyNwo
	Ca2fsHbOgud52bxrhZDOePhce83V927M9vr7xMOqV3beDr6UDIQbY
X-Received: by 2002:a17:903:1845:b0:2f1:950d:f7ee with SMTP id d9443c01a7336-2f42c33e66fmr51127325ad.2.1796888248260;
        Wed, 09 Dec 2026 23:37:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm33747405ad.6.2026.12.09.23.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:37:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 07:37:15 +0000
Subject: [PATCH v2 3/4] iio: potentiometer: max5481: Drop unused
 linux/iio/sysfs.h include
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-b4-max5481-cleanups-v2-3-a36d00cadf7a@gmail.com>
References: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

The driver does not define any custom IIO sysfs attributes, so
<linux/iio/sysfs.h> is not needed. Remove it to follow the
Include What You Use (IWYU) principle.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index 431aae785..b0608d153 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -14,7 +14,6 @@
 #include <linux/spi/spi.h>
 
 #include <linux/iio/iio.h>
-#include <linux/iio/sysfs.h>
 
 /* write wiper reg */
 #define MAX5481_WRITE_WIPER (0 << 4)

-- 
2.53.0


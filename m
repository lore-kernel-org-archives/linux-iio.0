Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573246;
	b=mRDExnYEycz35eler/pViBpChU3n0GSeCgcVw0qnm7sWHmM6i1LrJfBlAhCMTH/+vKMI
	 Vuw/D6YGj6mWFLr28txltYeCapWUgQCzoQZlRG2uCjpOxJ+MjGeeJp9lVz+8n7UTy7M46
	 jeePKN69ie4u9kreQL3mH5HgTTGuPRBxRWRqkgBHa4n6AjqIdWIppaYaqC3HJeTU1pBtR
	 R+XGjZoOHMfmszk91n8smSjW2Y+KIRWWifDDF8hVGIK8kKa9vWalRCbyArb6cq3B3xQUU
	 sfzRL4/e0yI0gagvwlzxSWs/fA2EvagNqXdqqCD9EoI4oiMhPymDFu4t3b0+tneJ/DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
	b=0/UJfUWfxJ3d0bKS7qGEdyE8O6c+n+yTh1TQcgzOjPdB+d2S39mm6QyupMZgTa15WdxA
	 SW1BaCpg2HPJyPeiIrFPCzheMrp+evjX2oT4c2orMjr4kkAvBenFG4o3Jxg/04D8ptcKm
	 2YG9Aq0TrszAHSFi7EGmZRPyhtvUv7mAmvr94IYMLkA55kOd4ppDel3kfBTLEuUjOA+zH
	 s8q3ZmnYueLdT9seM39Pqdh6ZymXSnoBLBPAtftxTA/qCvBXBoWaGfsKlIvCpHFD9HYoU
	 oUi6UUmciReI5Jd6k3EZkii1JdA0xFxXqU3UdJJdJ4XGgQc/O9Oa16ufMIKUoAjLo+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6oUDHd+;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34279606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34279606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6oUDHd+
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387609bc451so1199559eec.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573245; x=1797178045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
        b=S6oUDHd+HxTS+Uv/wCkrHDq+Smtb4q4Yo5JmoopQozuV9TFE/PQcvbGMFbTRA/Qs+m
         O1U4zLjy30P7mW1ndS2xUFFQF4f/r+CZc37jIaahVprViaQmiYfvtWdcR0g5uA2np+f6
         p5Jrm21DaK8mw6wi90VP/12tcNQfoccis0VvBR4LY0qOkeVoJ9kPCNcqaWnOVoOEpZ+F
         3Rue+xLv7FembKAH5xCqv6c3FkeWIRVTQwLtSu7ys9pFLnTZP3+JEC6UxJbayGzL98IU
         TLO+PqRzWYyKdTFKHb9HDevMYA1Hf0AInGFc4JgLQGqhU3dVNXVU5C8qm/Q1BYpoCgL9
         4UVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573245; x=1797178045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
        b=bvJdFeHioZFA4Xbm6Ruqts6KaO78xYSVqVLEV2Uumctd6UM4lr9r0GBSOPX2RXXVZ2
         7OtwpYjJgmi/CCLNNJjmOnUpnJJgFvCXSSMq4T5HPZjl0XTIqrZT4qPx1mT13B7ZWdk+
         q75pa3l0kSdZymgw9DngirPgKSG2vdIJE5VJNJl7b9vcYrdWX0zAoTpAYq1g/tQDSmRk
         XS3eMMthT14bGvbofXGUu/69YzxImtdfdNulWqSa7l63vTAS9mo0UD7px/A3vujAPNXP
         cFqD+PwYXGE2vMM6xj7UgY97e0yt8+a27aGjE5Fo6kdgnT6Z8+jyTo5TETwSgeUMbZ2p
         VkPA==
X-Forwarded-Encrypted: i=1; AL+hErFtuQnV5wHnA8hJtOx+HAh4r7DKyAFAQKtJjw0to6viFCmI67HzDDMJHAmX1NLjadbY8Gv2koNRuk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UexxOY8oIdWvDbZ3F9511iq5pKzd6cVT5a8y+N90W7Zzrp/0k
	zaDB3CPh63L6ImyDy9raHz0ir1eNIwY39m+twpl5uyWZjGJmPaTycwG2
X-Gm-Gg: AZFdTZeqvG2ALd8dFWkN96Rj3LO2daJcDvUKYEJ/W0LVczsGvH/+Ufm7A6GTvqbW1/i
	NW8+GUwkXN/RCJl/+sKbAgu2FOryHIxYpoXhph0+js5toR73gAtlaLxq9p7evqVukUptD0hX9b8
	6SYnI7u5F+E/AGlU7wcB/XzyI+rksGHHwyG2tOQJW2BjTTSF5zBwCAUfG0opmVTFErLQ6wYqwBd
	KgZa+TlJkOHP01gc1KiJ7Z3zkGT/z1oz3U4YpCEgplz3ap8N+d5JC5lM+74Y3oLbE7F4WGvw8Xi
	IvKA8k/A3GKvqfiEAF+6zqzkIBP4srsp5GL6A07z2GyohxtsDepd2eHgs6OELRbNg76XMjcnku4
	BgRukKOXtCH7aikwZPAhdbaFswZDw02Xfc917+2bKWbI5aeuO2ekuMVX7kw1J6VNU1OIYhU1nv2
	yFHK4n02ZVjy4ijuQMf2N4WJPmPgOJw/JbAKQTlBuVNsydhYqoJpY39rWH90EsBWjlXOcM4I180
	Y/m0VnOZ7hvbGcbOpBSvyVo/fBKQDhdWJRoGXMuCqRNHccPk3LvRr9J3Mp7UB1c7MgVeqvh6l+W
	IFUFUfM6vWprk0fNtH6ZFmts58QlSgv3b9BBDxA3S7V0hdIvQVBxG9/qnq5xeLOGMwH10o175vX
	Xejpzs4gaUFWhoctlMR7G29WabsWIMDEa1uCwmO3wlR6fWWs2/wT3V2RQXEOJTacEyC4vZWE7f3
	BHNt8lKdZXQ7TVT/V4I8CMEmDFHUNR0guL71NOJ8O0RQ==
X-Received: by 2002:a05:7022:1718:b0:1b5:b7c8:2607 with SMTP id a92af1059eb24-1b5d70fe51dmr7986377c88.15.1796573245012;
        Sun, 06 Dec 2026 08:07:25 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm30491798c88.8.2026.12.06.08.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:07:24 -0800 (PST)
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
Subject: [PATCH v2 0/3] iio: proximity: sx93xx: reject fractional event values
Date: Sun,  6 Dec 2026 21:37:15 +0530
Message-ID: <20261206160718.219937-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

sx9310, sx9324 and sx9360 ignore val2 in write_event_val(). All their
event values (threshold, period, hysteresis) are integers and read back
as IIO_VAL_INT, but writes are parsed as IIO_VAL_INT_PLUS_MICRO, so 1.5
is stored as 1 and -0.999999 is accepted as 0. Each patch returns
-ERANGE for a non-zero val2, once at the top of the callback, so it
covers every event value and not only the hysteresis.

This is the follow-up Jonathan suggested on v3 of the gain/threshold
series:
https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/

Changes in v2:
- Return -ERANGE instead of -EINVAL, and test val2 != 0 (Andy)
- Rebase on the current iio testing branch
- Link to v1: https://lore.kernel.org/all/20261204163201.924347-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1 for every patch, checkpatch --strict clean); I
don't have SX93xx hardware.

Arnav Kapoor (3):
  iio: proximity: sx9310: reject fractional event values
  iio: proximity: sx9324: reject fractional event values
  iio: proximity: sx9360: reject fractional event values

 drivers/iio/proximity/sx9310.c | 4 ++++
 drivers/iio/proximity/sx9324.c | 4 ++++
 drivers/iio/proximity/sx9360.c | 4 ++++
 3 files changed, 12 insertions(+)


base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0


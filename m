Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516725;
	b=S2/Z6QTxL7JBIaxkI+jbRVfNWayA/sJlQ/egnkgfwQzW7L5BftVhLd4JCcutb0Nr/7Go
	 8IdxpOYqDqtCbgDRtJD3rlT6A3Wvg68gu41PBvoVitleCD+6dRpiJ0zjFamfE9tG9Frls
	 TIRDAQ9kLgGtarsCgvIZC8xY6qAGhWxxyVfMGXc1lJatSQwyO1torrnfKJsbu4DoO8weo
	 QDdbh0cLz8/AJ0BGrvYQW7x1+fuMSepLYhR9p+bKjhDYTwPiexazLpVmZVmmMzu0OoP/Q
	 9i1wR9s30JxnYygXM4VynibYgxCHnjoPEeyw5t8ilzBpfLJcO5vjEgGHddRSf88m66A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wGhA2r8RYK9JmwCrXte8y72Zwafq0qrYeHItTw/erkQ=;
	b=dxYsqSprKKT2BKoRPonazRvi09wbyMhr2q7S0O+caIl/88JJaVArh2mEmGxuiOADLtfC
	 E1Dbalz3/HEuI2JJcISACYQSJ7eKVvAXS91iROrVhzs6HwvRTe5pVZCE7UJrGe4fGtHkl
	 Ag91vUOCAvBERxRUha4dem9idlcaxKIL3fOo2PY5YjhL3W+rY+wCnLR6v1wEHIU50Jsu+
	 9jzOHYsMqC5nGdDDi6aeGvQNeDAvkOTcDOLShB++CtETzuGDIL+i5p93ctzd2JoJXvfaz
	 BUUKZxWlSueS8p4KB2UPkvK48Ps5BjvWRM3WjF+gTSHpQ7crdGRDE6/weZoDc8q4uJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P4p3/IVk";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75304606A31D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 14:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75304606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4p3/IVk
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f037bc348dso5365925ad.0
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 06:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516725; x=1798121525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wGhA2r8RYK9JmwCrXte8y72Zwafq0qrYeHItTw/erkQ=;
        b=P4p3/IVkLgrg7wx4PdLnG4VmgYj8aqK9JzH1hStsSAEBS4Kko7VfbKpaFhdXOtPX7O
         qzsTNcK4L9wly1qULf8GWTCVtzp6cmYR1lrrfMtK5v9gHLXJ3CX1N1XATOBm8ff+nRx9
         FvM7tHcnHI1qTPIq5S2gvpuWbOGF5tQgunSHueClwYLMtm4iY0mnWw8NCRz0EWoNlvjm
         V41vtDFLkhQp4y6Toy3IbiQU+kXke36wt2aH/bF415NGp7HUx4dtbn1U5Z8Eq/Pea3OX
         UTlOTL3oMV7j/GDQmakzDBvnearqowfOFPkZhCr3wVFW4OhBZM1xdJfPgTfnFMV2tPvy
         WVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516725; x=1798121525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wGhA2r8RYK9JmwCrXte8y72Zwafq0qrYeHItTw/erkQ=;
        b=sm4TNo5B/dDg+rWJtsEADVIXrOnEmHcSN6f7qHqUFHn9mnOdn9qRJK5edIJ7ky7yhP
         kxVRBnUjvG+XhT/HVniWcNQ2uLWDd+iESIbnmwhVzsmPv56MsAmUhUjKcCrzUkNH0Sz5
         Kz730LZCgj9GSTnbdlrrKn0z+G/8Gudt6QqFFlt3L4nXz/FVX0qK6wgB2/hZ1tYnzZ5l
         J+1ZFmucYQ/6e8gZRKBXYiiVjyVmg5SPBt3N47IiBkOV86qJ0YxUffB8vCvPWm6gnyoP
         AYN60gk2RHJrFmRUXO/F0skSKVzHOuATgU/P3ynbGUO15v05CBb2qsDFvdw+93soOvAX
         jXxw==
X-Forwarded-Encrypted: i=1; AL+hErEb/i5IXqXQmxObCQyRr+gUpGmEu6PO0W4FI4Ef7XEOjLFilWTWHHOZ9IMc8V1iYaNDpiVALWgSAnU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIEav5r+wMIDQ4r5czIZB7Ntc6KUOTfpb4HFm2CYOtz0t8Ry3c
	pnRWjHyaLwHEqreqmD462LlzkRyE9pvpJQjiHv3y5mitoNld8pkkOspB
X-Gm-Gg: AZFdTZcdFV/1Ks+VR/Sb+Nu+t7jai8gnlUTuzCV9NdkxvSzlAUaB8MKPRh2ahsytWOs
	mcLaeyAQ1vP5PcurFTk2IlHB1fztnm2t7h/GnaHsVj8whjaEXJ3pngjKBPE6UI8+opeTw64ia+h
	O9u4cb2mrCKqGcLu1MP1RO9iWX/Gv1x5TOOjJm11BFYMVKu7yvWc0q28WYcyiQ+dj/UcZm8Sl14
	mVFDmVaUs7BwxLC06niSW+voKXmp3Vq8fUOPipr9ZGl5ycshtYc2KYWCfurfYn7Bs0QGe/IXpIj
	5FUNnCIt8HyPxW4tuw1ZSKqq7+Ja31vACar9eKlsIr4zZKSX2796tjp5dGNSW3LEcGZ4dgcq144
	Dx9aJIFvuXo/7M+GvbCNhtI88u3tZyeW1OxYHIiyl7H82bSO3pF8XA+I3PBZrbjBkhFdFcC+z/g
	yc6Oxx3XS8IRMAUWa4L7IEHeu6E68464D3H1Jaw707PKY0HSGWwzHcK1rHynjAgJd3BdWqeCXkH
	rQhWVvs4EedGV1TdGQBnjZ4ZNR7/PKs0K2X9N7llU2jrdxlmhw3LfxuD5DerW8JUxIsSKxTAGkY
	XGzW9+3Cu0AClA18fdjLgnSltnjWK0h1xj2MvQrsYBYzpg0HU/5baGRVLOavXA==
X-Received: by 2002:a17:903:22ce:b0:2f5:2064:a3cc with SMTP id d9443c01a7336-2f548c72a2emr21079055ad.31.1797516724763;
        Thu, 17 Dec 2026 06:12:04 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm75739195ad.26.2026.12.17.06.12.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:12:04 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH v2 0/2] iio: light: gp2ap020a00f: fix scan buffer lifetime and remove ordering
Date: Thu, 17 Dec 2026 14:11:14 +0000
Message-ID: <20261217141116.191004-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series fixes two bugs in the gp2ap020a00f driver:

1. The scan buffer is allocated after the poll function is attached and
   freed before it is detached, and it is leaked if disabling the
   buffer fails part way.
2. remove() shuts the sensor down before unregistering the IIO device,
   so the sensor can be turned back on through sysfs in between.

The series is compile-tested only (W=1, sparse, checkpatch --strict);
I don't have GP2AP020A00F hardware to test on.

Changes in v2:
- 1/2: embed the buffer in the driver data instead of moving the runtime
  allocation (Jonathan).
- 2/2: no changes.

v1: https://lore.kernel.org/r/20261213105148.236017-1-vineet789thakran@gmail.com

Vineet Thakran (2):
  iio: light: gp2ap020a00f: fix the lifetime of the scan buffer
  iio: light: gp2ap020a00f: shut the sensor down after unregistering

 drivers/iio/light/gp2ap020a00f.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0


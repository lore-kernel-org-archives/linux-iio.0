Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231681;
	b=SzXun49W6xf3dF+NxC5vE2MwfoeYCp3tLMivih3IfCBjxuzbcfVdW+ZjfyzdjbnVEtoA
	 T68B7duzB5nkOmY8jd7EmSYJz8ALbL+jY5fUL7oDr2mwBT49hONgzs3eTivO2jx/n1WR4
	 1l06ZiS6WlxK/tjLkWuVsy2cYTKeOC80bhCsThOZWUQnh3zVlZz6xNNdFDRIwGENTzrxF
	 nBj4ywDMdkj/AnqIK8Gx4RRlhnKF/FG05lC9+4py7Fg/KyNBJjspo3eKmYwkGd+0ojFcp
	 VKJSZPCmYgziflqsR8789M2ADq86UOUiY/V7r9//UiyLEBjXjTJZCPm/kSX+PQixnAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
	b=fwk/hKpGfoNLlgoWVvho+opMknEqCO9qSpyfOYAKFkdlVXprv04I7/lLXCLbQGJ71vDY
	 Szct5TrJ2GLIAdycPlA/yuaRcAyu4hf46u9+uvD3ln3f5+1/FWuSRHXUjRPoihXcWnqpA
	 KtSa9zxYtL5+cz501q607J6bZjc5TqTgO2aOwIWdqevVLEp0Ah8wyYEbyr6Iq/TUGgJDE
	 ijASS4YbqKNlfkTgvtlVd4wfIU5k9tUclqjJ+zDODokQc52PeDHzwRIKKzgCK/FAcUgHW
	 BjTPTAGQx8851UJo35UvVVjM7zB6l5cgHK7s003N5/liDL/8qnLQMCccl1pjSdeuyYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REpT2PWE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F9B606A68E
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F9B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=REpT2PWE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so25240415e9.2
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231679; x=1797836479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
        b=REpT2PWEzg0AA5Sfdjsme96gpKNt2KTg6bKnAIqUorJ4YaFu2kxR6gV8iIb/sJso30
         fiQ+19WRsrSitDTFE9E5TmHrYIP5PCUfBrF61MSJIoIjSdsY/mkAxJwh6V1CQ7kUsSV4
         VE0aJgRlORMLUZ2hG8l64mwrIu1khItk53qTIA2RzoAj7WRC3eEd50eVKGxIWo9OEt5O
         32Tm792JYxbHvvVbJiYJ6ZDVm/Nfj8oWEK7ts8WBhovPLcZO/HsrkUoWXVpxCMZ3mfC4
         4haE7aPcp0K+328ywTqEurBydaGf7nopHdDifzqEnd/C6mT0l7CfwerGIz8TqTM2btD7
         HGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231679; x=1797836479;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0amZeecH9Nb6ZB5mVUvJvU6PAGsJIzcXgIXtRxUQbk=;
        b=wDNiGSkl/1cyXZ32ktvog22M6jpeGP0iM1qQm830EF5q96Vev+dGx1ZX3asZBQ4JXw
         zVDOaRBt5eHojxWJ/uyqKgRrJGvPVdy3fgZwsj1bLvlrjzQu0u1klqaWzdKC5PrRTMyN
         bLRIaZ8l4tnAZlHyxMfFdeCwn+ootpy+nYOFJQjot4TlLx+OJMilW+EVe/Lk2RrkGd9h
         mDH9plYqqvsqE3Xdp+O673XXW7lmCYPbAEvSo7IzwartB++89DRLU8Awgf+Laphy6lG0
         i2cxBMRzGNPn1efhJzvdb8bngynitmjJXfxUcFeK0LA5POWO1Segev2I7HMt7LZaVCEO
         i6rQ==
X-Forwarded-Encrypted: i=1; AL+hErHOPcXFhvKHcKEEX7XvKc1wFWBWyhCozQmS0rPDtcqQQ/5hAVjakz2/XioAHGVXOdbdpQja5Ovs5XI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sFhLLWUSBkpi04OIc97C/rKWfCMu0cb64VzWdt85uP3mbyHzN
	xtDCnLYMKYApMLutS/NP5V+ImRjPJkrsyicUeaRKtv5061soqzcI9bU9
X-Gm-Gg: AZFdTZfO5+HtPn8Vyqbs3YrifhPNEC6QtIMareXP5NmUJD3eHBizpnyIr8XkdtAkr+/
	f/WVBN4A7b8FjhC+3W4fTqRLqRMWzb1Sf+rV/dPCUw9JNT9sAZuTADr/caVTWy9kbvRmifdWA0k
	HWy3jj4NOoTyMhVun1vIWsyPFK4Q/T0TwMMOcXTWAX7fBGJXbUZYFA4vPrhJ4gFUsVxr3h7vyz9
	Mj/9Ar2HhE1WnkRDc68LFr6R1Naxo0e99GpbBwH4qydwkr35Io6J0ESBt+anBRTLMO/0BcrIzyM
	5LKHUsc0MJTOXHS5b/hcXJOYOXxcrJz4KrTBcMBJI26noSQVzy0AxUK2D28df1sDLfGbrszzPRj
	DLwnNTlNpfCwht8GIAIrXFGrWIKIp57QrvZlHMzwLVpD1vkTVzZLtXzdZ4pPArOy4gw7fk6TQdV
	xD3ebTevbSoD5xQPKaM4DLyIT7eL/vjYomkt8W7Ka3Lh54rPu7S3JYRg+pli3bAtT7iI31Uo6NF
	efd1+2VwYf6fzXn/Q1gBt20IZ5/9Q862V80UBFhDrhH56ibClVojz/MTu83DTKmjsQJWJpNpyby
	N7hoChChA1zlmXV9stUsCImD51yIrVXYlj+JgY5i+AoW
X-Received: by 2002:a05:600c:350f:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bc368947e1mr91030685e9.22.1797231679241;
        Sun, 13 Dec 2026 23:01:19 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a47e991sm177762095e9.6.2026.12.13.23.01.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:18 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 1/2] dt-bindings: iio: proximity: add Imagis ISG5320A
Date: Mon, 14 Dec 2026 10:01:16 +0300
Message-ID: <20261214070116.1262687-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233342.098bbd88@jic23-hlaptop>
References: <20261213233342.098bbd88@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:33:42 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > description: active-low data-ready / proximity interrupt
> Active low would normally imply a level interrupt yet...
> > interrupts = <0 IRQ_TYPE_EDGE_FALLING>;
> The example has it as an edge one.

You're right, that's inconsistent. The INT line is asserted low and held
low until the status register (IRQSRC) is read, which is level-low
behaviour; the vendor DT just happens to request it as a falling edge.
Since the line stays asserted until acknowledged, level-low is the more
accurate description, so for v6 I'd make the example IRQ_TYPE_LEVEL_LOW
and keep the "active-low" wording so the two agree. The driver uses
IRQF_ONESHOT and works with either. (My on-device testing used the
vendor's edge-falling; level-low + oneshot is the more robust pairing,
but say the word if you'd instead prefer I keep the edge example and
just reword the description.)

Thanks,
Adil

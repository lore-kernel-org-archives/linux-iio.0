Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686870;
	b=L+bEZSoBSQToftFtSWX9EhmQg2UurelShMJH1tO2Wb6OVsF+zdyu3GcVRjFHKlqIuCbN
	 1RU/Zql5jLcygaRuCYQX8FkWu9zY0xMKeHBU/E9uKjSbXq/6vK1zLDbb0LXbIHqxoDUG+
	 0NGx1cgKsUP0J4Cnac8gY0YihQHyMVjjMIEaURYazjM2BRQkSRhGWY1Bz1yBWzXM+rGVM
	 j/wn295xuWNxoBlFT3WZh/M3j8vuh4vAPQ4d1Xj8WoIqkxggkf9qZL7PWaizj6zB0YlSa
	 TgfSKH9q2yxQ0BekdLa6Co5iI3FD2obB9qQwx/YGLnlvZGF2iEOG+sggkR2D9kntuJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ruBNQpTv6PP4t8Ty7w/vELmX3+DiND6fIsdOfKLwxv0=;
	b=aCBnuV/STGoapDAqsBHIWf27y2qyWhs/Az8TWxT7YrboaHnAi9zeVC23AoRfoQGPi8th
	 K0xNoLQFEHCTP+6hbrFElMrTmjHYA0MiJ8S4q/3fV1ZoRYwtCo8zJzbRYSNzs2ohJocF1
	 jZZvfNigjdBP5aToJk45zHCizu15z4Ocx9lctz8dZe57Sxa/IhoHUcXBlFEFhPE++lmBr
	 lno8/m/kOXGvNiepB9HzhWhRUddY2by7EShqUMX/huEpMyJpgpooxVHToYEGxzHDNiLyW
	 NWVX55tVzif1Elutpp+vRoNJlLrKrURlZ64nU0tCA+nvQAEAfCKOUik0VpLY9IzmOiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWKzkoT5;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E918C606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 03:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E918C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wWKzkoT5
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f843a0e381so14562685ad.3
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686869; x=1799291669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ruBNQpTv6PP4t8Ty7w/vELmX3+DiND6fIsdOfKLwxv0=;
        b=wWKzkoT5muUy/C1toMDPM6UCC4erAAmibXsgCj2uRaawwaByks4gw3FEUTiEIl5NDg
         F7fIGGsZriYnWDfwxfh7yI1oY5C2fAfxfJZ9875S68viE9nIE/PmPmoLG140kU/5kyVq
         gjDY2V/+kJ/ak92A7G2XT1Owthc+xtN8WBIsgmrmTw0sFDSMoDCOmpoVFoNBNW6nVdZk
         6ntwjRNFqo3OlzWNogPbCILa/Aa14h2iliMAr+DLKEWMggWqEorkSS4sfUxchZ6ZSVnT
         g6/t9xu4Lkr//O3WPeykUBsrtDUqNQECEVkmKglmDX5xDkaUtj6FX6hsSXxF4tjNiMbf
         OWTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686869; x=1799291669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ruBNQpTv6PP4t8Ty7w/vELmX3+DiND6fIsdOfKLwxv0=;
        b=14c7PJREYAckw3joDhBmSUIJt0fcopENMVDSILvXULWgu33j9QeSRecNPDPO1/EnCV
         atk4SH25W7R1+Gdbd13OjmT1NhtEuOq60nJj+3bids5oZUOXs/gun3FeJT7gF2eRU6VQ
         SsZ7NEoVs7fEUHFkMWncOFP0uFbzmB4aFd/hn08Z5cHxJjHk+jnADOJ9g3NAsV8e9CWy
         2nSNoTAcqASbbhTgZ23zzL4fH31ZK9GnSuhTPra/sgncYumV7kCMTHbcRTA8BLGQ5yiz
         JxF+f6cK7Ioqw3zxhHU39i5WavaTC7379u3NdNOC9qE75Gkq40nHp7qm1esQwvZTLMnO
         pHUg==
X-Forwarded-Encrypted: i=1; AL+hErExXPS7Pu8AOSP6C7X2KmpfYHcskWtVJmQjN+BEou5PklPfBhuqtGxtYiRtwZ0qRLDTu4V1yFKmI/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg43fNz85/dARwRIt4xA4/GPpuLzAs0OxBmlGCL7MQ+4Xop92m
	WvrZan15ahob6ys1GZeI5FCBkseeC0lT4ud0Llmar3Awg5hbQiSN06YSlKWf27JMb9jEOsnh
X-Gm-Gg: AZFdTZdSch9GIEYAZwY8GycI2jkLgduTPTOmXCYQ/HipNowBZIl2NSvhSLH8mPTXJxR
	8qf9vahTIXRcYaiP4e6aDiaDFt7U6GiZA+nhaBPhst9BHWJ6xXAsmkPDMlKI0C3L13DnmGTWm1t
	b8Vak2DwDBgnSwfeghjagi2N37NSPSmtqNa1pHWy16MnlDNhy2NO5KX05iHo/2sga/sbONwFQ9y
	TlrImFhfVxGrs6FVJqSvBhPZENLibvLwehUBPI54r5VDt9Ifg0gOFVITbvaTDvJYel/l3qs7O0e
	dD78eLyUdbV/HRML7186cx/oNwnDy6XSNoOSTznNR7ES1iUTKt57ShtPwxZMBrvMkz+oHULIakf
	rV9tuS93io7Bp/EjMjxL4Fho+eW7ecp0SXd2xfCsaoVEzmyx8B/CgzQFJZyJkxzUj1DjPFSSatT
	297sZh10JrTxAsKJgY+s4ID5gx7jifWhfms5Tk3C91nSap5ZUNC+DQoKbogiA7DT9ouw2/X9Ouf
	v2r/N/pyAVhzxfchwWwgUQ6hSqtetzRzACMWHd+sSuvZrZpDRg+/peOpSRRERvY7g9EDxVYWBNf
	sq60vxj9PBEGh3KaE3DwTLZuHB47owuIA4JtYI//o02dLQmmhkhb+ADFiQ5RorfUBWIMe2ZhvTv
	stFY/ubzpUa2/p+ZHDIsTVA6ycTDnSZiqUhWKsZsgRVP3He2AmcjRuU/AI5VCGLsVL2hq3c6Ieo
	M=
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id d9443c01a7336-2f77210e1afmr241701445ad.20.1798686869231;
        Wed, 30 Dec 2026 19:14:29 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm226386985ad.53.2026.12.30.19.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:14:29 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: peda@lysator.liu.se,
	jic23@kernel.org
Cc: andy@kernel.org,
	dlechner@baylibre.com,
	liambeguin@gmail.com,
	linux-iio@vger.kernel.org,
	nuno.sa@analog.com
Subject: [PATCH 0/2] iio: afe: rescale: Handle S32_MIN in fixed-point scales
Date: Thu, 31 Dec 2026 12:14:18 +0900
Message-ID: <20261231031421.614-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

Halving a scale of S32_MIN in either MICRO or NANO units gives
+1073741824 instead of -1073741824. The result itself fits in an
int. I found this while checking arithmetic boundaries, with no
hardware report and no known in-tree provider returning that scale.

Patch 1 keeps the magnitude wide until the final sign is known.
It returns -ERANGE if the signed integer part is not representable.
Patch 2 tests both formats directly, including a minimum numerator
or denominator and the positive result just outside the range.

This series applies directly to IIO testing. It is independent of
the negative fixed-point offset series. It does not change which
input sign combinations the scale helper accepts.

In QEMU on x86_64 and i386 the new KUnit case failed with the
original driver and passed with patch 1. All 59 iio-rescale cases
then passed on each architecture.

I used a local Coevon 1.4.1 adapter to trace the paths and generate
boundary inputs. Codex assisted with the fix, regression tests,
QEMU verification and patch descriptions.

Carson White (2):
  iio: afe: rescale: Widen fixed-point operands before taking abs()
  iio: test: rescale: Exercise minimum fixed-point operands

base-commit: a999f037d999464714494a93d3c784a0b8014c43

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231678;
	b=uT16HiGbAhrZJ9oaYcD1UDiidoFB3qhc4aEsnRpH1rcWkHyxd/d80qp+Ax4kJwMEevrm
	 H+qArM2VX6YGI6dy1eJ2ga8QV98zUKyT0GYVCaMlVT6yeITmfzZRWoorkoBSB9Tfz17xK
	 KAXqAMfFjzfQnR2Nx4Vf7YUNUIjmjLphkk7emoi/HGcJ84eRH7/J9WyfBKkBujHF0oHJP
	 hZNVYnX3mYCYzMgc5PS+qD/Oy/cqiRrhResUAjDxKEGgS+e2pbBG+yw05rX7eidILlNxp
	 H1MLir5CzUG59Coj/SEeOHS3IQGEbxvBDDs2Q8g3rXoHRogoOH13YhRkliM58XTg+3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
	b=LsaF6bttQpSrRjt0yl3kVDwAuvuqco+IknePw1+M/UzReh0MwCAEcJ5ikK7PVuk7JZh4
	 7BM/pRUTlnsZ+PHVaat0Ab6qdrINp9BbUbqhLD51mw/s3uLAQnOCp3fHa52RqhIlDYz4h
	 n91cI3sqwakIFf3DyUzePznOFeNcuTFCcDxwNqsJAD35RaIJcfoex6DMRRWOvLS2757Bt
	 5F5u8g5KImIZYRljjaRRQYAi4+SH1zxUE7jW0TmUnCkR2muRWqmZRQnxsTYEqYIusG2g2
	 4m9hqrvW5wR26CNcGjTW3Mj5M4puLqgWk1hGwxCpZLDU91m8+jxbEuppnBZIT0UKwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="llob/f+N";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1719606A339
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1719606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=llob/f+N
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so1749506f8f.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231676; x=1797836476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
        b=llob/f+N3o9TYIWwOT47Cu6UbHJ28x4hSIZjYeP6a4z1RsQE5tvc5OVfmrhpdNviiU
         D8CrrcruSrb6Xjlt0V48AdCsHrq+HRC4Zpjnfh5L3naN1BF5IGacn58pjdfANVK1BsP1
         +vUlzr89DpcYHONUxhcLBSXB9BsPzcw2pasz18ypYXzXgaFHfxFCPpWEWJ4YHdg6lJNo
         npOsw9V3wDXPclRtSnO4LxkqgcbMKWhVfBd0wY8EW/QeFM+eyM/9cD4kCa/uiKpyhyN3
         WkeIR+apBX0o7a0iOtxE7RErTkaIOLhldrQ3y4/TWzF18OcMGMPqZqj3hF+4stg3atIu
         H5ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231676; x=1797836476;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GxE5un3J8RVbHHwT8ko/QndYxA6H4StrNXgZ9Lz2b4E=;
        b=mWYlgqOhyPgALOcBXN8tkSIFaNs81MvUpW9lHgs9v6fmeM6twzeRMfUmo6gZ2zp89Y
         AV9+LCQ+5en35NYjReIebz6wEz20qXgryWRBAXIH2x/BSgc7KWX2bwmLZEzThYbQRbTn
         ZASAGZq4Hj0C12B+oM0tYcqosJkWlrlFqM71Mu/wZk3kw66v2ZnpSrQU5E3/2Ob+SVDB
         +vbrCKkPi0uu17BAPTj06z5RoTWGUJW9it9QFjHbYplZqEdpUv7CNG1zdj49ZYquyqs4
         0N1Cd5WTVkiXVw4J2TBqq065lITcF/1tS5L2Ylc8t2cYlN32neINbU1zyJ+qJgORC1dF
         K8kw==
X-Forwarded-Encrypted: i=1; AL+hErHXCeq1TsgRzW7IgiFTgoDuvL23hLsZPAButcnp1HddywRW1OfK5QYSO3Ovi0AFDpmpOBMO2MRwLTQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt9I4Hj2crV3nOyCcgWSS21PtLqpXk0UaEUBivAnLdnGU4ynmp
	DZ3zEq2sMnOJQjUXcPvTwRa1y3R67TuiFZM1TMO3ojal214dccCNRR5U
X-Gm-Gg: AZFdTZcnQ+Nwukf65jzU2NTx8jAX/pFVaovMokfwCY4Z/UI6omkJdok0MQ4WZyE4Ye+
	aDwmLn9EGn9oV9WfewiAk7gkk6YTXHxR7eDu95ytRwmeiD4c3ZbOpIYN3MMW4dDFmAhixk0iCmY
	j458LUO1gzcLzAcwNjsi8x1My4oi8/Up/TkQUd1I725utb2r6Zwe4lk+HsvE5e4UmuKF3QzwjO9
	rmWIakh1VjGHVXBA1Z3pFd0E47WNNuu76S+9qeYALNHvFZFJg7wseUF7AmcAPqxTolw+JUlp102
	dxP6Qp5jwQkPLYpbf+Aq3yGZ4pNyb5ADZqMyEFrNOpPbxmzAfOEUF7PbVLCDEcvGgc09OcSUd4X
	RkMPBrjFM6GrwIqkqD5iY4qkL5GxVJ36rTMe4hwFzdCHXZkemhV7OkiGhpCsyl/eggE0W7ivYPj
	IbXXC7rWaXfwEXaOJZ9fN3+Kde8+OBuFGrBB/PiM0QWdofG8wBdJxBe6IJuVs4BP3CBgp+QUH7b
	pm8IKQDOaahPcw3OVRhk9eAlwG3KKWZKxxmVaAWjoqnQCOg/GLbea6g6xkugStD/GvnSiJYfrD3
	PexloTeo3I46khQU2OlKkwTVBGOxNDSB/aJ34ZwzsER6
X-Received: by 2002:adf:e013:0:10b0:492:a72:9303 with SMTP id ffacd0b85a97d-4e4e4bf3e13mr6840715f8f.22.1797231675944;
        Sun, 13 Dec 2026 23:01:15 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9157sm8002447f8f.26.2026.12.13.23.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:14 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 0/2] iio: proximity: add Imagis ISG5320A (Samsung Galaxy XCover5)
Date: Mon, 14 Dec 2026 10:01:11 +0300
Message-ID: <20261214070112.1262511-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213233612.183712f6@jic23-hlaptop>
References: <20261213233612.183712f6@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:36:12 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> Take a look at what Sashiko has called out.
> I haven't looked into any of them, but there is a fair bit there.
> If they are wrong, then just reply to the thread to say why:

Done - I've replied point by point on the 2/2 thread. Short version:
five are real and I'll fix them in v6 (the uninitialised cdc/base
subtraction, the auto-enabled IRQ not gated on ev_enabled, the
IRQSTS-before-IRQSRC order in events_on(), the missing synchronize_irq()
on the teardown path, and the double runtime PM get). One is just stale
changelog wording I'll correct. The last - pm_ops omitting system-sleep
callbacks - is deliberate; I've laid out the reasoning there and offered
to switch to force_suspend/resume if you'd prefer it.

Thanks,
Adil

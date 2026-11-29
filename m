Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978831;
	b=MKTNsgClwHQrWs8PkFIk5RFUUz9lZxK659HkDfPoiSTarAFNOY4Pavfe8hiCHpQJzQC7
	 eD4VFFJz7GcfELxUow/tA3V4ZnKa2+Rho4OnhnojoTdBXayNgwDcU0YKjAM2ALgpxhjUU
	 Uzthpr027446WFi9tCufWJGTgP+am8NRCt9ONLOTgbvZ9Eb2J6/tJ5fhKjIqL5d8UOpur
	 y/ohqb3W96lTOXwgws4tbANi1u/xXYoiWjT8T6PLXOjf8eWf0lbomgqKSxQacvUiyxxQC
	 gEuPBTVFBcjtvkgXa+4WTf+tn18v1aZYW9zXa0oXxvVWhOAwSE3ECLbLRHiPQ11VRqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ANxT3/cynQbVBXwEBt/oUaB0lcPZ8omaH9UQHy1dm+g=;
	b=1fkH1tmvlwb+Ujuvq0LG9N2Qw8/lKbKYIyGlnrPSiImis53HanX2KC1zGTcHG8UuKP6y
	 7aSR653ayCvjskcLNoPrNOur8WovvIXgNAINX8x+6MzBDmq9SQZJAbr1jAyNVYkSVDGL3
	 lc8PZJtY5n0mdSBFC0p76aJLSvGj7IUeb9Qz18JfuMnDYRZ0yKY0dDRpUOw1A5jDtAoyT
	 oIxOcoYjtzw+d7GSDXRI967nw3N9u1ld7UAdhAuhyh3eyBEtVZGjnpG4iRb4/UKOV2WIt
	 KkD6odzDr13z9kgqWuN5ZPZ4nqmCh0fAGRrQPyyKuzNIecos12tZ1rR/UxJW4GkkxpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/K7gxOY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717F6606A31C;
	Sun, 29 Nov 2026 19:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/K7gxOY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369631F00899;
	Sun, 29 Nov 2026 19:00:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978831;
	bh=ANxT3/cynQbVBXwEBt/oUaB0lcPZ8omaH9UQHy1dm+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X/K7gxOYH4Y7lIV6Pu9UjbfsRSkgKseBgOGD1jF6mT2GluuF28FdSdO/H4hT4niCS
	 kbt5qx/xBBnuEsv2S4xqYkmwD6CgqMLWhxsj3MjuJ2mAsyrn85nW64a4tSvUTsdEmC
	 4K4BZuDsYaxJ8gIYl/gNT46WDERTxGwufErPA1/UxHNUiD26leC/JQAuUQF0JRmN9T
	 l+W7L2z2qUvWTKuqlO1g7UYHop//N7eYMZJbOZw3H+oNwgweIkzFGExsx/fU5ODyu5
	 fiE9DF/ReBVgS8N7bU0HUzc5MTa/JW3Svma+8DMnrUxLKHctSZhyayaCKmjDfEshvu
	 9i4s6B5K7thoQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Jonathan Cameron <Jonathan.Cameron@huawei.com>,
	linux-iio@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y] iio: frequency: admv1013: fix NULL pointer dereference on str
Date: Sun, 29 Nov 2026 13:59:48 -0500
Message-ID: <2026-11-28-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128-admv1013-61b-v1-1-c9c20290b9be@certik.com>
References: <20261128-admv1013-61b-v1-1-c9c20290b9be@certik.com>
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

> [ adapted to 6.1.y: keep strcmp() parsing, fall back on unknown values ]

Queued for 6.1, thanks.

-- 
Thanks,
Sasha

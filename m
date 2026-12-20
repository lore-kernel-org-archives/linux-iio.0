Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782575;
	b=4TBDzo7rAFPtkBlm8+YLMUwrB2ElKWN2gimcBYi458ZziTewPWEeX00WUcAZHFJDwr1J
	 z43xT4vMUbxjQQ4SEykqJhN5XKTLRRrERLk2YVtpA/bWRgFhWZC+fReGYC/WI9lwru9Hc
	 vitGuJbcBP9QntJ/23ZYF3s69uXrlvH1jW/oBXipC96BKYcRiCqc/0QUN0a5/RbynxikJ
	 FBfNMcEEt5hP8epXtMhSf6G/0P/nqtmBNkT9xqUON+5CfWc87ArGgbNdCA05/SPnXZXPz
	 xtzZJrgTmsKnIOeprLlbe0bOvhLteIWR1s3mumS/e5nWkCCVYq8qDXGEyVjBIhjhCLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782575;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qxtodECbRiGtFhdhI7Z3/mhLNp47vG5XnpWxkZO5Cbw=;
	b=FTP4FcXyPp5SxiA4aJWJnOApeKgxY0ANBlt4oSdhdfHL+kVVB8Au++ta/jRTiza+V/CC
	 sk0z/hX10Whqvx1ehPOk/NgWo8fn5a/AreqchdbQk9IP1NdvPhIupp6CRSBtg5oLYlZfU
	 MSZ0iBVeyEIX+n7+5J/Pna6RM6v4XcU3bjKJA23Lk+Y5q3SK1ABUYEkcGQwTnoU0GWaOA
	 On6tpvEH4eMHrJ3e5qZzOYyYCZQQqVxk3biODGo1QA87vIHssThbt1yu8EfZXmr+fC0a1
	 xQh4j7QR1lyMbGhv5VDT6JYJNVZi/m3spNFrPbNkw9VgH7FWhUJ23u0vQZ+dHr1iKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c6/yIMHm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A587606A31A;
	Sun, 20 Dec 2026 16:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6/yIMHm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C931F000D9;
	Sun, 20 Dec 2026 16:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782575;
	bh=qxtodECbRiGtFhdhI7Z3/mhLNp47vG5XnpWxkZO5Cbw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=c6/yIMHmCH221uypoLAbfNMmKyu0hM9WA18bv1DFIfSauajo4+KOCmO6VRxBziy5q
	 Rh4Q2RzLgHoXnGnK6crLTdyOF7Tx8zdNyH4gcF9S4+aSfnAyh4WLsCUOWc0OufkrN4
	 RNqcg1IIV2ZK99qa9Qs9AuMQ9xmh6KtTm8l4FanoQRE5DdL+ct0XxdzhzALeDZdYCV
	 bSfc7VdrQ7RkAIghknhibtlAwpRMKul/PsDt0/zErrdN2eCVufEFTcvDdYy3wjCCyn
	 V+dh5gRGYiOWk4VoRs4m6DzjZ6lVhmRNYTUT6wT5qFGYyh9r2Bgo5MDYw90ObkQ7Gl
	 A6HMCNdMilRAA==
Date: Sun, 20 Dec 2026 16:02:43 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Conor Dooley <conor@kernel.org>
Cc: Janani Sunil <janani.sunil@analog.com>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner
 <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>, Conor
 Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
 Janani Sunil <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 17/21] dt-bindings: iio: adc: ad4170-4: Add AD4171-8,
 AD4190-8 and AD4195-8
Message-ID: <20261220160243.084a5098@jic23-hlaptop>
In-Reply-To: <20261218-same-demise-386ace6d20bd@spud>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-17-8c0cc98464b5@analog.com>
	<20261218-same-demise-386ace6d20bd@spud>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 18:35:30 +0000
Conor Dooley <conor@kernel.org> wrote:

> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> pw-bot: not-applicable

Applied.

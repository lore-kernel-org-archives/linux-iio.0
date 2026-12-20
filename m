Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782649;
	b=Ox+8g76l770ySFyREzwmyCXFx3S06f8/GABidau4aqBaYbdV8epU3RtUQ30XAwirO8Cb
	 bj+AiQ7jAuAdESzVUBIdzr1U5X6JKTeryUpGrn7DT72iWKGImhbauVE7mmv5F6iSwLgxm
	 6QhexE4WCHwoAQIpdxm3k4YukNWCMXOeeBedG7GbyTBiFtdTDCn77t6/vhFC+ZQQ8zIQO
	 WeRUMXGcwS7YPwC3OEgi9zLDpfHLptTsGB11t8hl/bE+c6eYwWMbnIKZyMkRQ4+1p5IUP
	 2gMW6TnJDjz/IHmf36xq53v50rMTQCZw6bR0X49GloGZ+BCicfInKNx2A/3CWOOo9yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782649;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7kjnJ0DSIQ1sriNapooJX6wyhDr2qeKDSb8DlftxDao=;
	b=E0Wnmvs2kRixRI5h5DBhGvs4ao4hdkiZLx6USzbFzngwHarwCBaRpq5+KHz2v7HVICVS
	 EtJ6B+ukFL20Pq3GqhTJ8JolDr5yZBcV+fAPqn7lEsyMuw58POWg9fH3qGHdDeqMun2La
	 msDCKb74f2Ar0vzdHVZGrY3tSfm3zok14wSbA5mZrHn1eI2PPCYsXoenM77Mft1vm/MG8
	 L3SpvlCRfPp0swNCip0RCWOEBumUSt4fkcekgCHE5ZWqK12BCKGc3TlnlqX/vCmNicebE
	 AJ+JlDxMYxoCCQ9495A/TOd6/vGyiK/xBGKf0u54ykrN3zaBa/wD/6o9KloFLXmSzNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKysqUq1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DDC606A31A;
	Sun, 20 Dec 2026 16:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKysqUq1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A37281F000D9;
	Sun, 20 Dec 2026 16:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782649;
	bh=7kjnJ0DSIQ1sriNapooJX6wyhDr2qeKDSb8DlftxDao=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OKysqUq1X7Dhsd/v8s9x8DfgXYQLAmzrq9WxfvUBfBsI8ihfePbNLj1468u6fHjte
	 IQqDieWzRa9KS82BaCZzDUTN7vdaQgyTjS5xY1ds2KlAtegeZSKoMspvs1jcnny51i
	 B8BePtMe/TjPq8nsSy/q1nzKDruCYriUZ/OA9ht0RXev5DwLsuwlnPVpnhKPTw2VoJ
	 BdtHvjheTCWQT2obwhGqNIYf/t3qXvLCfCVa7aLK50gVbIiBtJ1lR3CP727d5exKyM
	 oYi6nUnpBv3U6QWL+U81tbXotn8VIrcmnTGmV9Ae8Vlm/Vwtm6EXP6H/4JIdZ0Q2z3
	 H2qdM4SATfQEg==
Date: Sun, 20 Dec 2026 16:03:59 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Ana-Maria Cusco"
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 21/21] iio: adc: ad4170-4: Add support for AD4171-8,
 AD4190-8 and AD4195-8
Message-ID: <20261220160359.0a7e8ec6@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-21-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-21-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:41 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> The AD4171-8, AD4190-8, and AD4195-8 are eight differential input members
> of the AD4170 family. They expose analog inputs AIN0 to AIN15 plus a
> dedicated AINCOM pin. The AD4190-8 and AD4195-8 have no integrated DAC and
> share the AD4190-4 sinc5 FS range and clock divider, while the AD4171-8
> keeps the AD4170-4 feature set, so its maximum output data rate is
> 500 kSPS.
> 
> Set the analog pin count to 16 and enable AINCOM for the new parts.
> Add their SPI and Devicetree IDs and list the parts in Kconfig.
> 
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
 I ended up applying the whole thing so sent far too many emails! ;)

Sorry for the noise.

Series applied to the testing branch of iio.git.

thanks,

Jonathan

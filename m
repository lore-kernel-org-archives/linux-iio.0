Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781184;
	b=f4VCPEJZY2uxYeN6B78C1wSOcO8pcm0RlWQx02tSl7ViBXq7/yC6eO4o882FW46zJiN8
	 rcLaTKzGe0MzOK/aQHSRn/Hbm3sFGHeMpWOY94zoKTxzr3ORvRecP1FKBDup0MGSq/ZET
	 lEma2PtbdrWf5YZOtpaEswifjQcJHbdyRM8QuKgrZnGWSz1e81KzScFjbfgFZ13mBgx9N
	 AE2bwOR4VXi91CYi8DxWHfpFGHi3YfglpQdbcUh3xVpcIpUYL0IL7jge5e86Cfp/jJXZq
	 v3HCy2/RJ9arywTtKZMRKdeTEu12ckBbgguIS0MKyW2aAznBEn4EbBFAr7D1DHctCQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781184;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aJWaEl1ZMMm3s/SpDghZt5Xa9k+TRUt2RYGbqntnnjc=;
	b=CZWRoMSJc2dX/H6bR4kvFjQPDroqCephbCvo6y7yOBPKXcUfCgsfszTZvSoKIFXboTmj
	 zGdhrdjBmq6+xyq8f7AInt3E0Ee0afodHPVcTfQ9FSEC53AMkhZSkYvEIK0dAfITV4Azo
	 BLwrlLsqAtMk1xmp77M6JWOlH7eMidk352nV5WHENW0fy6N8qW0UbfXvL9RrNuI1Sgkhd
	 23hhIUbS3vgznmLeHBkwUf6Mz8T1CroTijECHtsyeHmu1UEvLKKaOqflJau77GFAQsOJm
	 3tNWb6pvdrDymy4yYG7GRR08KsTsB7W6DSJeiFfeTkikscCr027Q3WT4oV0elbKq3lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnLlUUYt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619E3606A31A;
	Sun, 20 Dec 2026 15:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnLlUUYt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781AD1F000D9;
	Sun, 20 Dec 2026 15:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797781184;
	bh=aJWaEl1ZMMm3s/SpDghZt5Xa9k+TRUt2RYGbqntnnjc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HnLlUUYtSrHLlzHBDigj6ctzBkqyicP3j39rXnVovotNHjWqvCtsKDM9TO3q6/PKy
	 Kj5ss11DV6uy9PrB0ep3fOdVfjSHCwPsuEM5mCY9LxwHurEOmODa+tA28QTX9ayY4V
	 rIjW6MtKCTXDAjSXhLWL3iC6eHn349erkDaQtUF776ryv+o6hXdggabyWGOK6jmCwZ
	 Vnf7wiSnZQOGwLdCSQuW8RURNPY0opKrhYWVHgNV2mcyUl/wJTbwCFMWGZOk8bJxqo
	 bmmTAcYXyu7vl9yWzqYU8E13LhA240xMeMpR4XioEoKVMxEmdP2LYwq8IeyKVt328J
	 MfQKokCdkoMng==
Date: Sun, 20 Dec 2026 15:39:33 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ana-Maria Cusco
 <ana-maria.cusco@analog.com>, Conor Dooley <conor.dooley@microchip.com>,
 <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux@analog.com>, <devicetree@vger.kernel.org>, Janani Sunil
 <jananisunil.dev@gmail.com>
Subject: Re: [PATCH v3 02/21] dt-bindings: iio: adc: ad4170-4: Restrict
 channel inputs to valid codes
Message-ID: <20261220153933.53a1b112@jic23-hlaptop>
In-Reply-To: <20261218-ad419x-release-v3-2-8c0cc98464b5@analog.com>
References: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
	<20261218-ad419x-release-v3-2-8c0cc98464b5@analog.com>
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

On Fri, 18 Dec 2026 16:10:22 +0100
Janani Sunil <janani.sunil@analog.com> wrote:

> single-channel and common-mode-channel select the CHANNEL_MAPn AINP_N
> and AINM_N inputs just like diff-channels does, but they are not
> constrained at all, so any number passes validation. Likewise, the
> adi,excitation-pin properties accept codes 9 to 16, which
> CURRENT_SOURCEn I_OUT_PIN marks reserved.
> 
> Apply the diff-channels constraints to single-channel and
> common-mode-channel: AIN0 to AIN8 and the special inputs 17 to 29, with
> no DAC output on devices without an integrated DAC. Restrict the
> excitation pins to AIN0 to AIN8 and GPIO0 to GPIO3.
> 
> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
Applied to the testing branch of iio.git.

thanks,

Jonathan

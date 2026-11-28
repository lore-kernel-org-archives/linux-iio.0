Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795903479;
	b=pzOoEgf1ymacCKpONJLTpcu96JfuJ9GKkoVj9TNarEHFXcR6IHyo9BhkpUX1BA/RoTcL
	 c9K/EL8ezFq5uX1VFdHh/YwC2ihEW68DZWtH9x7ipCq/XnUngjDnq0za4aWhbC/EroED2
	 qd1WcKuqtBzp2ThgnYgk+BzDjeZRY/vYJr82VQWoNWchacUG8wPoxGYuC1o0NerR6lgVa
	 1L9RRb6HO4+Iiy1UAY13F1G8CYosJiGrszBcVlbnTe7XRQ8ku26WSZp5Lz045P23wuUEy
	 XBHexFTp7miTW+vJJ8Sye3BwWX1UdF/FUQOriL/pMufTiNWcaqgZRhYq1S34tH5SWYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795903479;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5s2L0HALRAHz25j+MNFnuRJYMDFZeyXRSzinufTJdgg=;
	b=oixVwAIWsAwd2rDH0MSVtMvGRio8yJgm4uTOWqd2uhO+cl8d//Q08v/w6sydrgychrFI
	 vgk3oYAWc6yVkL1c4hu41TxIDFWZIXyFQ0dpG8tvCKfr21J5hTINsDYgn6KV0b6hsop0p
	 nhf6MM8Kqtc3ScwfsLRbPXo95Nvlc/eL/DxksVrGkCpAsBR9tjhpee8XsWWGGmNdmvY4e
	 xgwhiwN01sQC3Uv2Ie/htOqvZypwqnxujuRpmc/KrjAK8rOhmBWLr0dcHxTkv6HNWn9Et
	 lhfHuqCx1ewqd082II+qCEQzn2qb6py7IynKbRhbWace78Mshgi/tn2yGBA3Xkab8Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmBdzt2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F508606A31C;
	Sat, 28 Nov 2026 22:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmBdzt2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08EC1F00893;
	Sat, 28 Nov 2026 22:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795903479;
	bh=5s2L0HALRAHz25j+MNFnuRJYMDFZeyXRSzinufTJdgg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=mmBdzt2xQxd9JcidC5sJUJaI/E5RlGyXzMIEkMF6kqxO+fk7cmJN6f8l1IQzulmJG
	 xMHEgMicOwWlE/6UmKO9SJNlyRPbomLC8Cbnk7ejaYJ68rWbc28MLoitkbimNtlQc9
	 wpV8ZSFZWzGkuEwZKWAP23Umdyp1aGlnv1rmXw8lCAoydKD4UGcUmx5R99s8iazX6n
	 IA54QGL1/W7Y2HzKebRHkxAIQMaX1HkLnYckQmkujIIpo4SWGazIMKaj61bcwPRDbs
	 V6LaWmlGgQw5G6A6rTovfbCu0LzbsfduP6aIrXHz6urN/c1BNbqVBB/s8b8C1mv2WX
	 BlHRSoVyLmQEQ==
Date: Sat, 28 Nov 2026 22:04:31 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Matti Vaittinen <matti.vaittinen@linux.dev>
Cc: Matti Vaittinen <mazziesaccount@gmail.com>, Matti Vaittinen
 <matti.vaittinen@fi.rohmeurope.com>, David Lechner <dlechner@baylibre.com>,
 Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko
 <andy@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Marcelo Schmitt
 <marcelo.schmitt@analog.com>, Joshua Crofts <joshua.crofts1@gmail.com>,
 Radu Sabau <radu.sabau@analog.com>, Janani Sunil <janani.sunil@analog.com>,
 Salih Erim <salih.erim@amd.com>, Jishnu Prakash
 <jishnu.prakash@oss.qualcomm.com>, Antoniu Miclaus
 <antoniu.miclaus@analog.com>, Jakub Szczudlo <jakubszczudlo40@gmail.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] Support ROHM BD79111 ADC/GPIO
Message-ID: <20261128220431.6a5b09d3@jic23-hlaptop>
In-Reply-To: <cover.1795421473.git.mazziesaccount@gmail.com>
References: <cover.1795421473.git.mazziesaccount@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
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

On Mon, 23 Nov 2026 10:17:58 +0200
Matti Vaittinen <matti.vaittinen@linux.dev> wrote:

> Support ROHM BD79111 ADC/GPIO
> 
> The ROHM BD79111 is a 12-bit, 16 channel SAR ADC / GPIO IC. Or, a "Signal
> Monitor Hub IC" as data-sheet describes it. The key difference compared
> to already supported BD79112 is the reduced number of channels (16,
> BD79112 had 32) and halved sampling rate (500 KSPS when BD79112
> data-sheet stated 1 MSPS).
Applied to the testing branch of iio.git.

Thanks,

Jonathan

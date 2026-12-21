Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797888859;
	b=LIh5WpWnm1lQjo13zToW24Zv5gH3PBdCxwnSY5t2oLuYIpbnXjU0Rq247aKYapfPJE6A
	 AXgSKKH6KU1fB8cdWNBbUnHJFLGcrPaTicP1y961QqintzRNVayWjUdYDtKMJl88C8F3r
	 Mn/q0EQqh1FF0ef2wWPF1rX0OaCl1XLrP8wmhkiO4RtHZpBvwNaLJFjdJ8snGjgzOB7i7
	 0azHTCyL1o+I3GVDSTuRmhfG/wrB6gicBCQvMmHakDEgrhPgXSES8tUefZdThvh43cLz9
	 /nHpW1CAHTlsvIsV07Jxk140Br9EBgoGPEatZIR04vXxVZ6fmwkK4+t60xagiDZhfeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888859;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Rg9Se6Y3lkHleBgRA75nhaumjB8lsUKHzYzLqka2GXs=;
	b=BlKFuxQKu9KG2srEDJQ+mi6yojsTKiojVxOE98PrDE/TW0yszDN3sa8jzcXm6MEVsccZ
	 kDskyB1TqedFctEWsNfIHNWsnRoQTuUmMos2tE2lXCCvM24668whYcmJZ2iuZqXx7Bt69
	 xFuGvbIv4xmLffjzZ5fgTy9QubFt7uc9Kly4yiv87bpHCEIP3aluU37cOmhe84SZybMjM
	 fHLm5vRBN53cJ4l2VlQTZkYCmOVoi1km79LII035MgQv91NV9nVWZXAz/PqhMkF4Hcze1
	 dE+05E4qeG81hcJnEmDK4OZ42IcxNm9DBYUemdXZybOCayPQNmLMTkVq1haDIKYZiqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redaril.me;
	spf=pass smtp.mailfrom=redaril.me;
	dkim=pass header.d=redaril.me header.i=@redaril.me header.a=rsa-sha256 header.s=zmail header.b=mLnSXfwc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.11
Received: from sender-op-o11.zoho.eu (sender-op-o11.zoho.eu [136.143.169.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBB3606A31A;
	Mon, 21 Dec 2026 21:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FBB3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redaril.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redaril.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redaril.me header.i=@redaril.me header.a=rsa-sha256 header.s=zmail header.b=mLnSXfwc
ARC-Seal: i=1; a=rsa-sha256; t=1797888834; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=HdpGuTU+QpB9/b5T/AvNlwUsVfWPoZVSuh1KrcAKczCni3tmXLHBeCYq0Dz9OrY4yWoiyTWzV9KHSTn/ZuYI6CuUFh1lY6Uqd8wYAnCrG8YiPSYoLN+a6ezzKrBfTKHSn1n8dhlvkctflDkgGfHJynOYw3FcY9N/6tRJpnxeUpE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797888834; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Rg9Se6Y3lkHleBgRA75nhaumjB8lsUKHzYzLqka2GXs=; 
	b=e8TMtbj7aDbGm42QcNVxgFCPqMgI4277M/gDR4phM8BQzZuoW0jvmqsU2lsNM2gOIWCsa9Dp3vcMFjZgB/737eRXp7DPoUUIUMITwvxNL2Dczgz8HGx4QaUjx8VM13Z8EAKDz3TKQWotcvxFzGdGjZi7bWWhR90cmH1jd2AOU1U=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=redaril.me;
	spf=pass  smtp.mailfrom=fabio@redaril.me;
	dmarc=pass header.from=<fabio@redaril.me>
DKIM-Signature: a=rsa-sha256; b=mLnSXfwcMgJw6Rmy2ZexPH9ysUbCZG362E5CsKMdaD75br4VY0GB4bx4lUNANkTnAMvDzWRYnn2BkYP7joA9Y4kxK6JTa816ST28DJyfUTWqGstA5w7gjKLQ881A5JfvDjfHTB7IK+nH0Xac7hjDXhde8fg7kCOcbIkpgq+p7mo=; c=relaxed/relaxed; s=zmail; d=redaril.me; v=1; bh=Rg9Se6Y3lkHleBgRA75nhaumjB8lsUKHzYzLqka2GXs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797888831481140.87411709804996;
	Mon, 21 Dec 2026 22:33:51 +0100 (CET)
Message-ID: <25dcfe58-fca1-45aa-a304-197ae58b923d@redaril.me>
Date: Mon, 21 Dec 2026 22:33:48 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/18] iio: adc: s2mpg10-meter: add chip info structure
To: Jonathan Cameron <jic23@kernel.org>,
 =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Lee Jones <lee@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Joshua Crofts <crofts@kernel.org>,
 Juan Yescas <jyescas@google.com>,
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Fabio Forni <development@redaril.me>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
 <20261217-s2mpg1x-odpm-v2-13-662d53412758@linaro.org>
 <20261220201758.2560acb6@jic23-hlaptop>
Content-Language: en-US
From: Fabio <fabio@redaril.me>
In-Reply-To: <20261220201758.2560acb6@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 20/12/26 21:17, Jonathan Cameron wrote:

> https://lore.kernel.org/all/20261128-iio_rescale_platform_ids-v2-1-4c35f16c4f77@redaril.me/
> should proved helpful once it lands.
> 
> +CC Fabio.
> 

Thanks for mentioning me. I submitted v3, let's see how it goes.
https://lore.kernel.org/all/20261221-iio_rescale_platform_ids-v3-0-e4e6dc9f15b3@redaril.me/


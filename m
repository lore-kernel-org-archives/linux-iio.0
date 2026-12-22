Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929211;
	b=tZHLMoglQ5kNmu8H18oM36aiOedfCSMU5vHSV3IFKw8WYlpJKfDYvG62Yru+TZT9Q88X
	 EHqAM7ZWvDUrt/tlKFJ0V3CqDraVG5KmZLyg/NOwZAd1HYrB0WZefkB8QE8XAwtv79Qcw
	 AFbhvRlTDYOqAHms4K7YchUOm/H1MbHECCFK0bTWCXb48sLKDWt34zEnxXRebQxVcp5QO
	 yfM9wXrQO3wKR0L1Fmh2KfYx78Q8sVn0+kiZhBrMRAdyw1R1PDDeepWC0zwJ8YpBS0maS
	 XivoiP5mOHYO8Kok9qrV10mwe7I/2Ul7XYVjxNQQzlB8yR218ww72iDwwuwZIinS3Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929211;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+UgqD5txv7tdBac+w2GD9Dzek6llF/zkGnZ5ebyS5Yo=;
	b=AuV4ICazH2gk2cgJkozQ4atL/zNOchdGkS1QoaVGSHx93Pa3BjBiwMM9pgYbSbxpo2A1
	 zKF+bQu8Fnf0CEF9GpHMv/PYH2Jv0pmAAQyF9WZQ1D91oA+EsxovyciNUJKXB9Qj1U7qH
	 icosq9vNbIGTpUYsvvNbhHA+Wmr3HO4WCG1K3lFP54y4KbL11oARUUyu6NbOcdpaL0FOS
	 YMcmuJqPtxuuYfL3gzBZJ6qhuBY4DClI+xiaSyCAFwJycIu4Mvv64jky9co7GFTFTzqML
	 VGutqOdoV9JPxMWrxwaFGr+b3dRWWzW0HYCMpPvjsDBdh7Qk5u6tb+ZQh8gIf43jpJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blcT81cc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8709F606A333
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 08:46:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=blcT81cc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01A801F000D9;
	Tue, 22 Dec 2026 08:46:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929211;
	bh=+UgqD5txv7tdBac+w2GD9Dzek6llF/zkGnZ5ebyS5Yo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=blcT81ccJir3krpLstu42kLWyvutOI1/xr1qLt0tDZIBT4zOoVkqFH6zPo3RbNMON
	 byGUVE8CHZQYRwNCz3xOZCTKdWqmh/nokgInM2rngyfWgdd7TP4hoV14KqL7cGcnmg
	 SfsaY2cI+vSENpG/aSazHtDNTPYmlCSatSQrgsApJcDWpprYS4fmo9O6cYV1KBwm4m
	 Ewlw3dOjEwt7QZXQ4cABpBkbwlGrtTSrQocNVvCBAzZhe4aCD7XPQ1g+MCnGpo/yTM
	 JEyBu4JflqnhiTrKHBCQ4rE69XSMKXkk/Jxjddg0arWSds95sN83G5bt7YW6KZW0Lf
	 4i2TwTDMefQmA==
Message-ID: <0fe1b99d-6ee2-4c49-aa1b-88d7ed866b88@kernel.org>
Date: Tue, 22 Dec 2026 09:46:47 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 0/2] iio: temperature: mlx9063x: Reject zero emissivity
To: weidongw@illinois.edu, Jonathan Cameron <jic23@kernel.org>
Cc: Crt Mori <cmo@melexis.com>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
References: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21-Dec-26 23:42, Weidong Wang via B4 Relay wrote:
> mlx90632 and mlx90635 accept emissivity values below 0.001, which are
> stored as 0, and the next object temperature read then divides by a
> value proportional to the emissivity. Patch 1 fixes mlx90632, patch 2
> the same check in mlx90635.
> 
> Found by a static analysis tool.
> 
> Changes in v3:
> - Move "Found by" to the cover letter (Andy)
> - Split the check and return -ERANGE when out of range (Andy)
> - Update the @emissivity kernel-doc range
> - Add Crt's Acked-by
> - v1: https://lore.kernel.org/all/20261213-kbug-l2491-v1-1-142eceb8bbe1@illinois.edu/
> - v2: https://lore.kernel.org/all/20261213-kbug-l2491-v2-0-2f19634095d2@illinois.edu/
> 
> The fix and the changelog were drafted with AI assistance (Claude Code,
> with a second review by OpenAI Codex), then reviewed by the submitter.
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1):
>   drivers/iio/temperature/mlx90632.o drivers/iio/temperature/mlx90635.o;
>   no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> 
> ---
Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts


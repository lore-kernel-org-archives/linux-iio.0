Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188575;
	b=jqAC5duiPrfqe4yQwShqad0SMV3Y5p2XeeK2avtmOAkA+TGPd92tJQ4jvVBCpJbAKOVv
	 ZKFeISErQACg4Xv3PcBQhKiXIql9EplPge5pb6w8T3iIkrf/xt5w4dmaLPanec4AsJSvr
	 TL+LbW6h2gwhpowMsEMoSqysGEMRLAHX8YoSUzI+VR4Jgdf7AR8JaMuiy0nEuxrZUCspx
	 HKfC0XGjs/bmjvUsry6hqm/w7P03H3UCd+59gMJ/w7aC2uNeYsWYfoKL8+dXSHfyzTrR8
	 jYC4B4GApgLdXhfyTnSu/mxdJMoMwT4Ep71mlkZWPgRbDdriMLVbM7CAU7omfagQsjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188575;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NjxQigj5BdzBcbll6XfhwLpa+YZSViwv+OJjKRdvyfA=;
	b=BzhaA8XWqIxxSXxdg08XyX0ZbhO+P1uVc3IKmN2dOdwduTp63+r8lGNhQAwaRuRN32uh
	 3TS0Npm5GBiBicpKnq2NL2cgaYgo3CgbVHssALJdmHxkdpFv6+9vQWv6eT4weeoILU8QE
	 EG3SBDZmvoo5hfX4IZs6jwf4WE/6/6gv8S1UdVc2T7R6qkTbdQ7/z1BHWE+aUGd7wyEZ0
	 LOE7YObAImb0DMvkrS2pujdMtoHiLp+pTUrYRw+Dcm0DWRqd4nvYpOiIajX3Npy3MhjMQ
	 OV49T3I76LqlN20KjgCIwar/UUgqat0N14hwi4kNubDBQ7Vl86kFLMfn93zf6h7YRmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qvor2DJO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E804606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 19:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qvor2DJO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6FC11F00936;
	Sun, 13 Dec 2026 19:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188575;
	bh=NjxQigj5BdzBcbll6XfhwLpa+YZSViwv+OJjKRdvyfA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Qvor2DJOdhLknDrrR8k8RUGbR6c+6YKWakvFztYubzRz7JZs9qN8VG5A1xGyDiJ8N
	 KMMS99uU3A97qQEmCEk3TRaBQIRIkNPVcb3fDqxIkQFbfzrSND/5g6MOUq9I6DGgUL
	 wx3DK9xPFI6drDqhoN8ex1bKKlwfug2nc2VqVH9GSW/4vi/vIDeyGue/86KhtcvRi8
	 7Tm8mm1EmctyWB69jNV9loohHwU9DHgfiOojr1J2RToA2aMMi2iilhDauqwylOvOfn
	 hIyi/xaksRgICaCWF1OP4sytp5KInf3ZpZwifS7679K0APpuXdwQNarMD7JLEIcI/G
	 AiR/D2DjdYadg==
Date: Sun, 13 Dec 2026 19:02:49 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Vineet Thakran <vineet789thakran@gmail.com>
Cc: linux-iio@vger.kernel.org, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: Re: [PATCH v2] iio: light: tsl4531: Use local dev and
 dev_err_probe() in probe
Message-ID: <20261213190249.2d1faedc@jic23-hlaptop>
In-Reply-To: <20261210155940.83224-1-vineet789thakran@gmail.com>
References: <20261210155940.83224-1-vineet789thakran@gmail.com>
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

On Thu, 10 Dec 2026 15:59:40 +0000
Vineet Thakran <vineet789thakran@gmail.com> wrote:

> tsl4531_probe() already has a local struct device pointer. Use it for
> the remaining &client->dev uses in the function too.
> 
> While at it, use dev_err_probe() in the tsl4531_check_id() error path,
> which is the only error message in probe().
> 
> Reviewed-by: Arnav Kapoor <kapoorarnav43@gmail.com>
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
Applied.

Thanks,
Jonathan


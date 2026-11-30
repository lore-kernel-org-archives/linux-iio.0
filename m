Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052564;
	b=G0q45ORxceWrgozfzXbw1lRO7B6IA0vUsckIftafK/PxX4kNevmAbv9QIo4/XIo3cJbT
	 Lg2/HTW0PiYoG1e96YcE9Kjrk4JBphZNcHp/RPZEJnO/Crx1gtWgjcbHayMhjHsdr2o/r
	 PIYv/UX/BGOpDFesY9ICX82QByZC1a9IP4qPOgVPdu7n0DLrjL4hUt/P/GVBxvvNkwTCa
	 p0X9Sl4rLXFpF4BUOafKh6OnPf5Yc376BJ1CxM4SEpuPMG7o0mwdD3vPdaC5awK1uLvAP
	 ik0CVUDc5phZXaAlJ+c7yRqrMj1a5FdVOoMHILDeja15iXbgFApxiNuQ4rCr8DwRDyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052564;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K6XIXD8aMnRfw73snx9rBQdYgqmRfyLe4LhX4Qnl4Rk=;
	b=Gi6C5ftO36lH6vSvHFO61q7WizeXikmBl9b23dqA9CPZUIGq5DeWYzfLX5TWSFfVKjPU
	 HVTaRfdtVqWrGxTsvvC7fpaNPEe/50bAdLST64SvKLllSudymbRKYxINJVXN2Vp0h3wUv
	 ssJyts5NdYTPyNFynZ3dp1Mu99rMestStunWXd1YO7VcY4KJkwFvFBXQ+ZmRLKl2jO13E
	 cVBz7WbwJtlq44ZVE1j1imHhWCwkVJPBnrgQqSHCAhxnnhk/fitjSUf/9+6wQXuF64D2V
	 crFQOt6LLLtxqrlXcu+ZnUFkZe9FiA7vd48KB5cHFpruKhwygvJNGo64lKu1cAEGkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dt+YLVeu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1366C606A31C;
	Mon, 30 Nov 2026 15:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dt+YLVeu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647911F008A0;
	Mon, 30 Nov 2026 15:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052563;
	bh=K6XIXD8aMnRfw73snx9rBQdYgqmRfyLe4LhX4Qnl4Rk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=dt+YLVeulkNaeqBRWZHANg9VzLb4CteX8Fz8Zq/o64I8XciVt/pTF0kXJph1CC+oU
	 ZDxcRUUQ0pqzO/YMhsI/LQdNLOS2GEJON5I6G2KHf8aO+dA8QvXR1FQXZKssQzIF69
	 Q9+BjfXguacYFX6HwXgIXZ1J5KJYQy78cX2MAPXXnY1s9plaj3yDeF79/33Z5GfBFz
	 P4GEt/YOVTq7UyuZzcUGo2nn+T9VzYfcDSlAiQxerZfe7eMm3Gv/g1ls2BK9Xtoucg
	 qZV/jIFO+EnTiYikKL4BjDhEwkeotKy2c6uPn4ERFs/T29eYZ9+XUxgqy7GR+gqOhf
	 dLT9TiT0IZviA==
Message-ID: <76b0b601-d6ce-4495-8aad-aab8fd4df2e3@kernel.org>
Date: Mon, 30 Nov 2026 16:29:19 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH] iio: light: vl6180: select triggered buffer support
To: Pengpeng Hou <hppiscas@163.com>, jic23@kernel.org
Cc: dlechner@baylibre.com, nuno.sa@analog.com, andy@kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130123954.73722-1-hppiscas@163.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261130123954.73722-1-hppiscas@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 30-Nov-26 13:39, Pengpeng Hou wrote:
> The VL6180 continuous-mode implementation registers and polls an IIO
> trigger and uses the triggered-buffer helpers, but VL6180 does not
> select the corresponding support. The driver cannot be built when
> the trigger infrastructure is absent, and buffer helpers also need a
> matching provider.
> 
> Select IIO_BUFFER and IIO_TRIGGERED_BUFFER instead of relying on
> other drivers to enable them.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: eeebe3937cfc ("iio: light: vl6180: Add support for Continuous Mode")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Tested-by: Joshua Crofts <crofts@kernel.org>
Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts


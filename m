Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981237;
	b=jmeqUWYtXcozFFdjeMhq5v/iFsep+c0OH+dG9wO81tV5WNnjekPQ11N+CGJsnQj8jbKy
	 nKh2GDwvK9R08GFUq+8yr4XN/XohJMOLePRg+4N8M4hviWwBpr/gCrUokSmqWbdu9mFXt
	 aqX13Pml1+Qgke5hLwntVe8UdlajEWGgCwoMNygyDLNlMfzeAzH+6B2rEZ/FGv2k7Fqqu
	 2dWmkK0NKUjJF0PFLVIt78Y4WSaCVgvf0NJLH5YvwgZxGHCd4MPjX4x4keXrZe45MAJZz
	 GdLi7kRUjfYKPVzMyK/QtSvU99cps1Z9OyDz2XydFKV+nQwo5CO3RHOFhg1Bm56l4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981237;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mLtnjIwEkyUvJ1k2/vxhn9DO67uXnRByaxDavNtp2yE=;
	b=cCERGwvZdnraFENI27MixgQPxMxUX3PdiM0JY9R4ApNbzAxQeD/4NOKeK0qGgf13xH6a
	 ogxCRtpVAp3meeVKP7ivKm8IW5mTrob//AuKYN0NbaD5nEbXPpagOyqDPEZKlaqG6NiBE
	 TX0oGGg1dlJQC/ehLMCy+9f5p0tdp2SA9+4s0yjSdTdrKloW/FK3CIjyvsPzJ9FV3oQCf
	 aH/+kzF+Nv5I6IXHOUI2hG+OIPd2aC38gZLxzhG2M1Cb5J7TWOXiI66/1HJRR70Q0MNN8
	 Ve4+z9lDEUPq0JFh9fLRcBB35GPJVS/YDi9gx/lE1oKprjsFnInhaxnoaAnd9R5orAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4UbTixX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A5B606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 09:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4UbTixX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF9051F0092B;
	Fri, 11 Dec 2026 09:27:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981237;
	bh=mLtnjIwEkyUvJ1k2/vxhn9DO67uXnRByaxDavNtp2yE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=d4UbTixXuqIFXDJ11f8ILS+DJIJUy2kbnZeZ6Um6dOxQ5Uf/A0QrxD7Wp3ABu9TcL
	 SV7IBDYrV7t/UWVoU4AEPEbFyTrPYRuQ11CovjPSOA67idp+aTYj4Eg500h+Pdowoz
	 gffuZH+oYu5s2wTIbVe3lVQ2JnbJu2fTeBHJv7YuCeVo8q5aurO4Av9Ugol1aQvygc
	 tcrrfUBQvnHlpnkvtgkVSiYnfAGpG0uRAbm25uHTtBnNZFUBn8JfuC9ltMDbErfqvr
	 r5AuvYRRx1DraudlP2bbRqokrwGky8xhCcBgjBIeEAdKeePqMDKA2VnNn7Gto8scpF
	 tvxJOu8kYFftA==
Message-ID: <b06783ee-d34b-4143-9ed5-d00690b0d6a2@kernel.org>
Date: Fri, 11 Dec 2026 10:27:14 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 5/6] iio: potentiometer: max5481: Store chip name in
 configuration struct
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
 <20261210-b4-max5481-cleanups-v1-5-3a00f695be41@gmail.com>
Content-Language: en-US
From: Joshua Crofts <crofts@kernel.org>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-5-3a00f695be41@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 10-Dec-26 22:28, Oscar Alejandro Sánchez Lucero wrote:
> Add a name field to struct max5481_cfg and use it to populate
> indio_dev->name instead of relying on spi_device_id.
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
Reviewed-by: Joshua Crofts <crofts@kernel.org>

-- 
Kind regards,
Joshua Crofts


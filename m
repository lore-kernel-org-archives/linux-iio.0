Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798143269;
	b=4D7qtGMZaqfrAt13I4vYjBV/gRhrXSqPnThFU0rktRgIlrkw+hIEE98GLO9z41UfxJEa
	 Vhm+aOi2mkofellx17unwHQV060OBeP/3zXXjugH8TnCjRHySeGFLUpx3LTqBVIytz7xc
	 ac4DE4U6HCLGRDNxc9/ZnGSA9dob3wVgJbEfWyRyNdDnDUhRuphvdVknaBNg6uWHu0K8r
	 dSdxLy6sFcd/wrWHHBr42mS1pAtmB4wX1sZs3q799sIA0UORQ41oqeS/9AxyaLaO6P2d4
	 jfJ7r4Iw2fZ0U6+tkAXartTClMF+qOG7TYpaUne6pOKsVX3nZ2D6n+AT79eaFiq5rkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798143269;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+hwn2vJkyva4dYJuqQ5klt1vjV8n25OwCzO7Wywamfk=;
	b=yMPS7CzR++ib1R774fBurLoqRnwA/8oVVBVEFbjRIxWQCHvTiRQa7depoKTb3DR4RP0i
	 QQxrgYsLYROH6xcFjsX7kM3w2sAfsG5vgNV+hMmS3GKa1Bfp6+ukg3C7iDleZReN6IZr0
	 xEyW/0GYMLzh6LdlY3ynd38b+dlEMxyl7D9fQHMTNYCu0nkwtnzldOWAlqqVo5fXF0/7u
	 MT1vCp/IxiE2rvwYaEb6bpPjSjwBBun7T8Y8wCQzkMz07z42ZNzY+fk0JTAzHetWP24Sp
	 ozUMrCOSC4xVehIr+GmsS7J8CItCwCz0S+vmUxke17xtWxUbXW/b6dbwuz1Sl8piAOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qtIBCNNm;
	arc=none smtp.remote-ip=95.215.58.36
Received: from out-36.mta1.migadu.com (out-36.mta1.migadu.com [95.215.58.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EEF606A31A
	for <linux-iio@vger.kernel.org>; Thu, 24 Dec 2026 20:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qtIBCNNm
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JU5J1iq+fUpOvdpj4lmnGG5XY/KDDaw1MQbSmSZVo2I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798143265; v=1; x=1798748065;
 b=qtIBCNNmKwdkhJDRbIGJmcHgtt5BGN4BP2fnsqkdDYpEObaeLFbJtSz1+SZDB2BBhj8vYVBM
 zzV/qikSrjacstxUzksOnt+d9TkOKIpfqFoq1qS8AU5UvNc8x+WinxRqlr/cC2CbXILBThEmXco
 CjoddfVpa+IT0GsXGU3FMELc=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d0452b6714762c97;
	Thu, 24 Dec 2026 20:14:25 +0000
X-Mizu-Trace-ID: d0452b6714762c97
X-Migadu-Flow: FLOW_OUT
Message-ID: <5a936bfb-81f8-4d5d-b5cd-b873b095891f@linux.dev>
Date: Thu, 24 Dec 2026 20:14:24 +0000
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
Subject: Re: [PATCH v2] iio: chemical: scd4x: cache measurements to improve
 performance
To: Roan van Dijk <roan@protonic.nl>, Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
References: <20261223233130.309793-1-vadim.fedorenko@linux.dev>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261223233130.309793-1-vadim.fedorenko@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23.12.2026 23:31, Vadim Fedorenko wrote:
> SCD4x sensors cannot update measurement values immediately, and it takes
> up to 15 seconds to sequentially read all 3 values. Actually, the sensor
> returns all values in one command, but only 1 value is consumed at once.
> 
> Cache all values for 15 seconds to avoid extensive readings. The basic
> usecase is to report last measurements to sequential reads of channels.
> 
> Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
> ---
>   drivers/iio/chemical/scd4x.c | 26 +++++++++++++++++++++++++-
>   1 file changed, 25 insertions(+), 1 deletion(-)
> 
> v1 -> v2:
> * change jiffies to ktime_t boot time to avoid stale data readings after
>    suspend/resume and empty reading right after boot on 32 bit platforms.
>    Based on review from Sashiko.
> * explicitly invalidate cache on every CMD_STOP_MEAS/CMD_START_MEAS and
>    on every interrupt trigger
Plz ignore, this version has logical error

---
pw-bot: cr

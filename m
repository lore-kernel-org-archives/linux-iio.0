Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575709;
	b=aQRCSt8BpGm8HCz1AdbT4NO9KqaymMOGwVArE0co8x9sO/+BU6sXBm744tup1fsgnCCP
	 hTgyoX5BCizS/wiXMq3WbAFS2VxLnebYFfXr67/zYtkZ1Q0eh3Hw0GKTuuVLqMeiXW91y
	 n01fqitET8FjrHngP2pM8qk+28YcKaEzK9qXZWMTBrq0pBWgKaReC6DlhMzwZXJNBmIQ8
	 B/R6Kywx6UmG6BrlnxxPvu0h+jyD+HZp28g++nIOGV70NkzV6XZoiv5BH7YRSkMzMh6ot
	 RRQspyfkF3+MT7dwJfZy/b/KgbdaufFQk6yuwhFYcoFvGwMGf5uFfgmahgfCgmLnazw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8O6X6y/YKyW9q3MDJgZdU1F8LnbZOpCUb0WanMnM9yk=;
	b=tG+G1vAJezccg8LBtGaS3g4ORebcjtcT5ewi7IC7yM++X4k1FW/BZxI9iYqZiwPp/Npo
	 ePdj8vZr0u3scHd1WFi5FXV4VuLScHaZzU8XYMQGmJHvyZk9nS2JLluMhTFlEBuhTdbpO
	 Apr/6Pehcnob4OkI/hLtaSnUu3Wmd3c7SU489A2fAgIv0fWSQzgJqINsZ4KW4HZ2j7vxM
	 4r+dPg47eN+LGGNJgdAxUtPZWD+paU/xQEOsvdoVw07OfkgDP9Uh+iMwPLyFX69cHmqzD
	 l8j4RLqiJyBuFriPblyXgc7VNJx+K+HnHN15lbcyWc0j4S4W4G80lPiNOLGv39WAHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gKaCO/TW";
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC8AA606A32E
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 06:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC8AA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gKaCO/TW
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c39d5028deso1098717e87.1
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 22:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797575707; x=1798180507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8O6X6y/YKyW9q3MDJgZdU1F8LnbZOpCUb0WanMnM9yk=;
        b=gKaCO/TWiw4VwOfFdSXUX0s+N0KC0oLfCw/USYXqrVW2QJ5wqz3cEM+uz3iO4Dag1G
         dPCxrdBTP/vR7MNrWzVp2UNprQAXWEkJJ4caUkJXXG1g72q5YUagmK+9jYGb7t5OMoZI
         MKgLVO8qk+C9ZE402YIOQivIuaTfvoIp07Kg09sqcxeT9g9A0Ws6Tu8bSbMIJAKEf2H3
         lj6f4G98jrO5s9ykbKX311xeSTw7jm3obyb1LrIrsD8K3R1zNPxVxFzuk9CtcWQhEG2f
         BpuH19JCOOirZ5QAMf0rRNJTMYHJKKE9U6wqKnlYarXNApjQFV1UG/vOug79f2bUuC+X
         aLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575707; x=1798180507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8O6X6y/YKyW9q3MDJgZdU1F8LnbZOpCUb0WanMnM9yk=;
        b=PKIEmS70f3T8uzcPAh9Fy3t09dDwDGLW/9TKZojyfnAf3U5NrAh7lFYktLdSmATW8k
         sM44YOL1OvqEIE2wOSj0bfPYbf2Kgj9cxqgNk0E5syXaGq5bYsj+G5paOhInWvI4froR
         cLOoeYGYrBnioWYI999S4acOo4BS7vAVSvjnmTQkFZ6h2/6D5ZAu/lvNd+hraTVet3Vi
         PLiEMOM70oOK38i0+Ikd362jetrK1jgOYu1SmFMLeoFYRRJ5Mg+RZUEKKXJQpY6Yow6S
         x0ZJG1fJK9iPep3d2SAY61UgrGR1hCNbYedmKbtFvMZKJDZfkAQldDgXfbCdUTzl/2sq
         0vHg==
X-Gm-Message-State: AB4q+uErLEYG2Wh4aUg8tZ5C0EzNjPZQnZ16vOLDhkK2NDZFLrPiL6Oz
	7hON4lSJN8PcjDySv4nzT5tUjuWdRfynzQuBr03RcuRSck1BHtw4vsG+
X-Gm-Gg: AZFdTZf5NsJfarJy3AR5aBXFBtGpUmRP6VhNtPEvmS0SQer1Yc4bdbG3xYBKncvBL43
	5wSaXL9ZX3HJHtZJwbVTp+n2L9ADKGLn81uF1yvXhb91ZOx2aZbF6hm50x3CBGIg7Jx69BZkYZ0
	VB44sqIBFQNe28KYQjD7hWc0KovFbFJScAMTNndS8A3x5iPl4tcVT7MBsfuY/HYqQDSbxnuIICW
	+cpL2XPIoUdZlZGF66MTD2p90z8v1UYnFdER6X2icNxSw3e0Sqaj2ieipH1ZR0EP3Esw5yaqaIm
	RscruqCz2aBSZ4w9HAL1YbCkAaqGAy9UTiEsxts2oOZ3koYExy/fZBnettZHzQPDRyvMk014SPE
	zjcnUcI7Dg+JoX46KPfWl4Q0LXonthbB0fnCs4twhopXH5nP437Vm3dZVwmgBrjJAaYFxLoYPmp
	xMqrW+hzjtrqkTWhpi//hk4QHVU0feiGJbkBBEtSpRE+CkMxwx0JCnErHKuU6jBB+5v4NuGEEAm
	Iu+OgEhA5/pR2FJv61wF03aqiaBL4lArFK4FzpGNp/CJe1eNFw7QKWRouYh6pOZVvSFi5wVAgZs
	+p3UD4sSm4rZZjovFJahBMjc2dGXLd1wgnXbGahld33bd5c6jM33Usvzj/8ZuXw72GvIgT1WnMU
	9F8XRG4OlbaaGShuM/ZrlegGTiEsP6IM=
X-Received: by 2002:a05:6512:33d5:b0:5c5:5490:d811 with SMTP id 2adb3069b0e04-5c55ae9a9fcmr1084043e87.37.1797575706720;
        Thu, 17 Dec 2026 22:35:06 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040df08sm2243060e87.62.2026.12.17.22.35.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:35:06 -0800 (PST)
Message-ID: <d50238a2-9b85-4093-97e9-7742059b27df@gmail.com>
Date: Fri, 18 Dec 2026 08:34:55 +0200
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
Subject: Re: [PATCH 1/4] dt-bindings: iio: accel: kionix,kx022a: allow SPI
 properties
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-1-490d0ccd4c57@protonmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261217-6768-kx022-v1-1-490d0ccd4c57@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 15:30, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> The description says that the chip can be accessed using SPI, but
> currently properties like spi-max-frequency will fail the check. Add
> support for them.

Great! Thanks for adding this. I actually think this could also have a 
Fixes-tag, since omitting SPI properties feels like a bug.

> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

Acked-by: Matti Vaittinen

> ---
>   Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml | 5 ++++-
>   1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
> index f07c70e51c45..2e2b516c9e5f 100644
> --- a/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
> +++ b/Documentation/devicetree/bindings/iio/accel/kionix,kx022a.yaml
> @@ -50,7 +50,10 @@ required:
>     - reg
>     - interrupts
>   
> -additionalProperties: false
> +allOf:
> +  - $ref: /schemas/spi/spi-peripheral-props.yaml#
> +
> +unevaluatedProperties: false
>   
>   examples:
>     - |
> 


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~

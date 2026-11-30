Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027921;
	b=Du4R2W9xMG3dKjeViMXk6ug256I+xcLclSzLhSevHVhco0+ZIVhQtlWdodinCGRvGJXY
	 75hiOAcpy0qOaM7gYs3JtcoBAE8BEkpu6EuiWp9kLk61WBfhs34KmF7ybz4U+biSD5qLG
	 2efzKQovScGhnLFbHltC5j2cfJO+nSTe8oiGNZQDcaR2JNWKY7WZJaFvzyXepvz0skPiS
	 04GOJg2CGliqWfzuHz8T344Ig4VXbxSWTgskU1EJ1kRm8zPYYhj0rFNYvCgZNNlqFYiAz
	 mJn3FYyVkKg0mhm40PfZeuwAy18Hr2WskVLVfM2weaQ/KsKyyzUJ3rXKErEnW/3FBlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=E1R95J6VFEJ1mXTXgq50QgJ1VUO0qxy386rui50CEds=;
	b=fVcBL/p19H2AWiwBw9wFZt/6WpmEss+I2c0q2NsHpO8OJPuEUUeh1iZDBJQ2vxRR0SSz
	 Hp6miXDkALAtmmIEPPnvGudskWMm7MQ5hxp9cbG32Yh3wJ4Odhux8kURDsRXNPheBMl1m
	 iWbOaZdkfqDTIqu8z8ZVZHYvRBuxH+fLFh77WE2SqK9kdkiy/+CrgWwC9u6JE5pqryNgU
	 hBKIDomRpXnJvKGCCS/fCIyCyquTbmNmR6F2gOyDM5TFxB4P068+wLk31bc2ZWLG5HQOC
	 WVO7OQhqy5M0Pvr/qI9EdN6+ySQ7GLvXyaXr8+N9jEm2r6e2T/og+fAOt6Dn3ZJl1pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HGaJwrsC;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44735606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 08:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44735606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HGaJwrsC
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so5335339f8f.0
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027920; x=1796632720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1R95J6VFEJ1mXTXgq50QgJ1VUO0qxy386rui50CEds=;
        b=HGaJwrsCYidGzjl9M626xWG9VUtohWPeYlkxmdlpWsXW5EjoP9C8fLLt3JA74hYFQU
         hnlE3xMTzKQg4fW5Ep9cYw8rbNwWbGUtvDerZeizWkAZrISFKjX1Vur8motcWhj9+UWg
         Zn5lVOoZwzJFOrQfU8B/dmZOJ5V8vQKefogFW2naxBRplSe/mOP0w+e4rjCfjWPVIPhP
         waIepJl+1frMuCMx5QAzWwxCbVZl06oy5sIagm3O5gYschuZADZV6EJKECFBsLCrjg+y
         gG2gIewXbFsoLbHHYHts/iQWcAzvyKTRdpo6qYkkQEbEpk0lpUe6F3eO8a5wc8+y6Qq4
         Icjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027920; x=1796632720;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E1R95J6VFEJ1mXTXgq50QgJ1VUO0qxy386rui50CEds=;
        b=jnoQgoZR07deCku0vNRnpcxN8ksOS78CP0UsR7OBTUGpSKYwbfwCHL/v+7pthtkdC5
         /HTUbWuoIpwyt+viEt4Fln1LgQAiKJSz3GTTpWAxRFuUTrkr2nvJEoKoKzrFNHtMlPtl
         o2NKjq+fVq3Y+Pss9aHmWGDdAacym576MtiqgbF/w10Ve/U+N+hXeo42KBEHNNIMgmcL
         SptmzmmW6tKOzlaviQhn6g9wfyxYe7PiGhaiNVeytgUAwAgTY//Ud9yuy9loizamJBom
         wFZV6WyLPHanaTNCG1uiC7dqO2ZzMoKtFKSFCA8MyPzL+hFjVHJr/vLomRx6ojW5YMWn
         LqXA==
X-Forwarded-Encrypted: i=1; AL+hErHeQjYPhUN1+Jl0Snbtb04lbSClifwWlVo4HulaFfkd8njDP4Tz/ITHOZWEq6BIW8ruhHu60hdqMWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1gM5pkV5s8IZG+z0IrzUhyD+30+PBxUfh/BSxhLVjRCukNvM7
	aLKgPNBMAanmrdo48YpoGlsc80eZWtkUT7/+lUkbbB7LSjVDG4ZhTCh+mOj17mkcKms=
X-Gm-Gg: AZFdTZdl/87ycjtCUm4WYcyBq45XJqG3G3alDS0JfZJWLIqPv2Dw6a7YBsVlOy3oqO9
	p0xzwsfktbwXSuzqCD+1Fr+K7A9CjgkTDauZawCj4/04TM+76bUCUxs1gYu61iTccQXLRB+LAka
	M51JkQayIw9rmuAWFAkdmwSIiRBG3WlBf4atGHdQkzgK6MgsjnH3rggGOmjyudMaJo7jpJ6zno0
	Tjbs1IfUEHVp28/xyvoLtjwjloIGjrcnfPtn2kFP/Y2zY8SoBjnqQj/0+RHdZwFEI3gja7xPfEv
	G0jw1iDjPVbXJ94lmeCaA4e0L6dlSx4k9v3FhC/ZLVsDl8KruXVEa6wMGtKsALf5A4Udlvm8/MO
	J6bkmLVfeU/3AQDF1tA099x7ZpwThAtshwqEUp+WKbA8+X7f1yPKGAagR1DDuv9OUXaDNJIyPAt
	M94dao+3jDiMVTFqN8WGPYcIyMLIK9mYI8fAWx9xbpFPeCXiCWxCWsXawl5m8KWIqac6zrQho0Q
	YLQIdxAQtBX9+4+Or+kwWCpfo4EsE3WMJ5N7w2BATw+msOthW+5AsyebmcvgYUdlLMsMrox+Qr3
	qZYk4yXieMoGQnFktn66IO2CqsVXD3HWpkYYJuIYoKwgCX/jinQIOQowl7Psc8SLGZIfQCmyVD0
	dqzY92Trv
X-Received: by 2002:a5d:6f13:0:b0:491:3fdd:af42 with SMTP id ffacd0b85a97d-4abb5cc19b5mr58556152f8f.37.1796027919462;
        Mon, 30 Nov 2026 00:38:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:948b:c4c5:28da:e887? ([2a01:e0a:106d:1080:948b:c4c5:28da:e887])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm62930848f8f.10.2026.11.30.00.38.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:38:39 -0800 (PST)
Message-ID: <7b1a9032-3749-4d3f-b795-3fb27207002c@linaro.org>
Date: Mon, 30 Nov 2026 09:38:37 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 13/25] iio: magnetometer: als31300: print the regmap error
 code on read failure
To: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>,
 Matt Ranostay <mranostay@gmail.com>, Abhash Jha
 <abhashkumarjha123@gmail.com>, Petre Rodan <petre.rodan@subdimension.ro>,
 =?UTF-8?Q?M=C3=A5rten_Lindahl?= <martenli@axis.com>,
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>,
 Tomas Melin <tomas.melin@vaisala.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>,
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>,
 Dixit Parmar <dixitparmar19@gmail.com>,
 Matti Vaittinen <mazziesaccount@gmail.com>,
 Stepan Ionichev <sozdayvek@gmail.com>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 Joachim Eastwood <manabian@gmail.com>,
 Tiberiu Breana <tiberiu.a.breana@intel.com>,
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>,
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>,
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org,
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
 <20261129-messing-fixes3323-v1-13-f01aa73aa628@oss.qualcomm.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261129-messing-fixes3323-v1-13-f01aa73aa628@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/29/26 22:06, Jonathan Cameron wrote:
> From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> The error is stored in err not ret so currently missleading value is
> included in the error message.
> 
> Fixes: 3c9b6fd74188 ("iio: magnetometer: add Allegro MicroSystems ALS31300 3-D Linear Hall Effect driver")
> Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> 
> ---
> Not marked for stable given trivial nature of result.
> LLM found during prep of a larger series.
> ---
>   drivers/iio/magnetometer/als31300.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/magnetometer/als31300.c b/drivers/iio/magnetometer/als31300.c
> index 2a2677428ed5..038d4d3ab827 100644
> --- a/drivers/iio/magnetometer/als31300.c
> +++ b/drivers/iio/magnetometer/als31300.c
> @@ -129,7 +129,7 @@ static int als31300_get_measure(struct als31300_data *data,
>   
>   	/* Bail out on regmap_bulk_read() error */
>   	if (err) {
> -		dev_err(data->dev, "read data failed, error %d\n", ret);
> +		dev_err(data->dev, "read data failed, error %d\n", err);
>   		ret = err;
>   		goto out;
>   	}
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

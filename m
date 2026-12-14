Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261386;
	b=cl4qo+ZtDcqTgX1lYSzi1JFYS+yve3xTr9ONjESxPvxuo0s7w196taPZGKohIkb0JcVl
	 h6yAQvhDxVgUon/hN35jGz7hD2W23Cwl8E7AiAoX5bGvmFyG7ntosnz821rPLR3pAM+h+
	 uA9+Ob5WZMPYnBVLADXnukeGZcB6IHCJH/+7P9xen/N95XNrMwdyprup72gER2rgbUGRL
	 qEX6aCcb2vWL1cRZ3NoOU2yiN/Psn62ctAMsCMsIfmtMD9pdWAmye8llu/PEgUaTRjNoS
	 hu0GDu7GkFsimJzZjWsQKF7ODd2w1skR0tJU1XRWsZ6jgtXAUYVT7zXIzxRGeUT0eDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YL8SWERqOQz58jL3HoSRP4CfrRlj0TKRTXf/XZEcEKE=;
	b=h4MwcGk1OP2PqLBMpj5+uF9n2Ot01nlZ0vxLZMxCnCuhVqvJxOwG4q11HA2BGuXjDSEA
	 zc6pNxrs94ELhZEVtgg5e4o1fnEU0dhHOZmzDWYqk6T7sDuGgq+keI//2S//5x7fy8UWz
	 EoYwjrDWbYvX9nRp0XGOzyLpDYqYGS0GBmY/CgUMaxv5w2XO8prsa7nqezKOLrM+xKKFa
	 XGSGjymLW1ZuMFDy76WaTCpCO6nWvNSof5zE3VBhGHAOr6yhd0/8bc7BaXeIwPjSHsZFs
	 YHdObgUdXXEyEiP7YaJZwr4zoX+SgGnuL2mtTigWOGy2KwhjCHMHNCIWWzZuGM1TM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTAHELVe;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBA8606A32E
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 15:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBA8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTAHELVe
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so2034191f8f.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 07:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261384; x=1797866184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YL8SWERqOQz58jL3HoSRP4CfrRlj0TKRTXf/XZEcEKE=;
        b=aTAHELVexJrUT1yh6Vht8bAoysPekDEXDTbnH5sknUYIDwM15ShKrN2q6BhnE2riP+
         gdEwKtQ2peaMcC3O6tEsoS8QThdAlG9/8ISNg9O2RHHwiXp4KfDB3ndd/WGLqrzrzRN0
         lfXb0FBZTGV2Tv2uLj8r8EZSkACihIYta2KM1hV5Ii0hxyGNQb+0QgCEiVPTgizMsfVf
         8s1DfoM88+lG3eNac7soguN8tVWy52TJbRj7BzMCrXkdlnMwmw1V3JDpYReHJHKk5PM0
         GaWgKIj+u3wzpWcllqK5yOyyorGRzap7gqxzqYsqPB9+Z3MevjFRpTGVtXOIB85WzcFX
         +yhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261384; x=1797866184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YL8SWERqOQz58jL3HoSRP4CfrRlj0TKRTXf/XZEcEKE=;
        b=cja2uQ1T2BWY4tQrfNcnsLFMzs69ktDpgtlq/XheHfvM62SIJ+rt3XFqwrd72ANHSC
         0nNF9ICdkcatvxDiB4fiDF8a3ESMI2A1xYzOA0xPRDjelRXli6OaCFV12WsFn4yUypej
         Nz8GaLoP4psuMt+IAWYd6H/jayJD+q02zToAJAmKHeWn97m5JQqTGsDufoC3ifq2jWKg
         NFONOybNIS0GxWTaZujiDcg0ut618Bs6TItWbcEPu6reDC5Kb8cC4UcAfFuLi6b4htEa
         3pFLIQxbObGYV2XSHmGdsVgTeGb282/J+K/9vQ62QD9Bnz23/zPpyBb/3i2nYOCDB+oz
         4qNQ==
X-Forwarded-Encrypted: i=1; AL+hErF2+lIuHnq3UokOti8JJdMycdiK0tSfHcACuQGyUvjK8cgfZbJTLh0VWN98IoZ158+0N1H55Gx3dJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMzLrYGS/q+ea9GLDdnOkXpgG4aHIZN6RB7WbYOaFBbn7EK1N6
	UySfwxBFkXfK6M004lCQiyh4M0en3l2n+k70AG7eBfMi33u63UKl9dpV
X-Gm-Gg: AZFdTZd1HGexjwR6Q6zr0GKtfqgdmbYr8VyUPnZfgXG+ML6V9pTZqd8oAGCFA5VEsSo
	IWuWD3EQ8xHyPfgmuWRTZc7daEQ53I9sLdiEfEDXdzdoJEG3EiuyijNnc9bHPGhOAhz69CgK5I4
	HJcCShmsqFnwsaSFM4WYonPuGjL3u1kZ4s1xg3d4F7FwRp9uhPvW5BBxhTJKIeBiyWzhg8kVYkc
	3cm7JW6J1MRVCuHC08CJfy2NKkprbcCxbn1IVh5D+ZTpyL5Ptjjw1trXY8InizZoIpJWB1Fv7H3
	0fvfPpvgNnezK228aP1uhhcdcSqKJZBprYn82LjfO27dSRsPNHVYmlhPWoos+GCr7+adb0mWKrN
	dJzXD74rrKwHVC1F888E3Dn7DTmWQyF7j2USGv9H2h/5atHwPLBEedrqly0CEdbcy+WVsW+k+sl
	um+k9aNnQH+bphB5RWaRCfSRJsrE/lLlnlei1YVHK2c7GwVtg2A5xdh3kCGrBLXQaaubMmGUtHf
	TjWCduFfld1tyNaBcXnEfqquzoIvMCrcvcWF3bzRBfPRITbpwPmX0YAFXTpn6Mk+jY7SYxFfI+/
	Ndhlc0Xqq6OD8DFw3RHcvtu2ykRFuXSfvDPnT51E
X-Received: by 2002:a05:6000:4509:b0:4e8:45d6:a605 with SMTP id ffacd0b85a97d-4e845d6a65cmr2166314f8f.23.1797261383911;
        Mon, 14 Dec 2026 07:16:23 -0800 (PST)
Received: from [172.24.138.145] ([137.71.226.102])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c20941asm10805850f8f.12.2026.12.14.07.16.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:16:23 -0800 (PST)
Message-ID: <92c53e75-40a1-439f-b063-84f9c11eb0a0@gmail.com>
Date: Mon, 14 Dec 2026 16:16:21 +0100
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
Subject: Re: [PATCH 3/3] Documentation: ABI: Document AD7768 modulator
 frequency
To: Jonathan Cameron <jic23@kernel.org>,
 Janani Sunil <janani.sunil@analog.com>
Cc: =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux@analog.com,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
 <20261209-ad7768-power-mode-v1-3-0489ab11896d@analog.com>
 <20261214030415.6171b8af@jic23-hlaptop>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261214030415.6171b8af@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/14/26 04:04, Jonathan Cameron wrote:
> On Wed, 9 Dec 2026 14:45:51 +0100
> Janani Sunil <janani.sunil@analog.com> wrote:
>
>> Document the device-wide modulator-frequency controls, their
>> relationship to power mode and per-channel sampling frequency, and the
>> decimation-preserving update behavior.
>>
>> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> https://sashiko.dev/#/patchset/20261209-ad7768-power-mode-v1-0-0489ab11896d%40analog.com
>
> Has various feedback on the series.  Make sure you take a look.
>
> This description is useful because it makes me wonder if
> the existing oversampling_ratio ABI can be used here.
>
> If not I don't mind adding new ABI but I would like to understand why it
> isn't appropriate.  Oversampling and decimation are pretty much different
> ways of looking at the same thing.
>
> Jonathan
>
>
>> ---
>>   Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 | 22 ++++++++
>>   Documentation/iio/ad7768.rst                       | 59 +++++++++++++++-------
>>   MAINTAINERS                                        |  1 +
>>   3 files changed, 64 insertions(+), 18 deletions(-)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
>> new file mode 100644
>> index 000000000000..272cd4f56d7b
>> --- /dev/null
>> +++ b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
>> @@ -0,0 +1,22 @@
>> +What:		/sys/bus/iio/devices/iio:deviceX/modulator_frequency
>> +KernelVersion:	7.4
>> +Contact:	linux-iio@vger.kernel.org
>> +Description:
>> +		Sets the requested device-wide ADC modulator frequency in Hz. The
>> +		selected frequency and corresponding power mode are applied when
>> +		buffered capture starts. The available frequencies are derived from
>> +		the input master clock and the MCLK divider settings supported by the
>> +		device.
>> +
>> +		The output sampling frequency of each channel is the modulator
>> +		frequency divided by that channel mode's digital filter decimation
>> +		ratio. Changing the modulator frequency preserves each channel's
>> +		decimation setting and updates its requested sampling frequency. It
>> +		also changes the set of available per-channel sampling frequencies.
> It is a bit messy because the filter type is non trivial but in some sense
> decimation rates here correspond to oversampling ratio for which we have
> existing ABI.  Might be worth considering if we can make that fit rather than
> introducing this new rather harder to understand extra frequency.
>
>
The idea here is to allow the user to select the operating point of the device via the modulator frequency, which corresponds to its respective power mode.
For example- a 32ksps and a 16ksps can be achieved with an x32 and x64 at 1.024MHz (low power mode), or x256 and x512 at 8.192MHz (fast mode). The control proposed here allows the user to decide the power and noise operating points via the modulator frequency and uses the existing sampling_frequency attribute to program them.

Best Regards,
Janani Sunil



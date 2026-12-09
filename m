Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825770;
	b=zqeNVXCnqdL2I+qDCvwyYbi8tW+prIBiW+uyxzZS1c/ICwYv+8A9DlBaF8bU5NTJI0B8
	 CThP5turgMZAFeHNVdMVmEF+h48kTSZADBeK9WB40QAhY/zG+hC/m2TNPRz/cLinzaKq9
	 Bx7t/DJSX+mNElPxayEZX5jKZWjCksbd1BMcdWESFg+khj9jcC8HR3Y7+TuN2o7xfeZ00
	 Y189AQq8cWeyn6TzwEzNKotUR5bEm69uPqKq08/Sn+1/ydrUlazmzV58NB5RFwuPciwyq
	 3DXaE20vTIV0Kexoj+v47kYJQGfgydb7ANsoyQ0yDbfYQ/c7C0uOUNmC9NIGVSGqqcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=O4Sw+2BP1AWcvVHyG0/fiK6vfNc1K7LvhbW0qea0EPs=;
	b=MgweNzyW2M9sfPVTSAvMfjeAGEL+QFuyTMpJiNYVy52GEqgNBxHS5AVthAax94irnCf3
	 21r1UbEmk1pvFZQOM9YOuRVI/MmKP8G2LGXxrsBtXFQaSu+eeWX2bkhUs6ANSZ89cvf6C
	 ImQAkNzO/3+cd6NrhsOu8ZksMPlvVNv3T3Y6+49Z8Xf6HPVQT/TUPASOCefSycmdpLnsf
	 BIfoxa7pVyylx1znKv/AFBzHPhybTC85PXpgiy49IVi1c+9AMZ4/Y7lKNS1dgL5Qas+0A
	 6SoN2IXos14qysKZ6zHOIgNQa4U/IPDK0JFJvJqJFlcz05mOJ6Xm2Bx3hyuKGk+nzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0glaWo2N;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E21606A32D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 14:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E21606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0glaWo2N
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so734942f8f.1
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 06:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796825767; x=1797430567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O4Sw+2BP1AWcvVHyG0/fiK6vfNc1K7LvhbW0qea0EPs=;
        b=0glaWo2NgL0Pj8U4IxcIXDX3grwyFJ+j0ad9ugUHN9Xgyakult5aGxvNAOLEyo2VgO
         Pre2LQajLrI2hJP7ZbyWlfbsSwgsvD6nMZNY8OluYorW+OeDKpw09quXZroNlaT4MHq2
         +OzI5mc1gZ3yPxz48l4GWhDHJiO4c3nc9w9Yn3tyAw/ePvdvx6Wu5so4GiljHSeMajGb
         ++hXuiIVq8Qn+Jynefm1GaedFHa5xv0yTU+28svhBcOnuY06LUIQuHjbE/rWhKs9iMcr
         KUzv/VqQ0ioNFa/sHt7h6XgsEo08vyu5VZ8qMQIv02xKvXJvgb0/YORjyaVz42uYiICb
         lqtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825767; x=1797430567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O4Sw+2BP1AWcvVHyG0/fiK6vfNc1K7LvhbW0qea0EPs=;
        b=k5MFFREf3C5jRHsgRr8bdHlQ7vGpuIqt/wZemBU5sVrjruEa/g5xn/AnRKIH1aPNus
         ksqJQ6ZrETyRu/4q48eGkQaP08i/f/rql92VKCh3V+oyOLCdJb3CMb9dqjWwgsEuxxRw
         wEHArJDqmYDu2XHuN7q4i+Ay+dF6bqDn6jqisQFSnI60rczpbYOUB1H9Jmymu3WUAnv5
         z7FVvfYy4kQgpbDvcuPBZEsLFf4darSArEDbs2ZXCgWX+RdtUkqJY43HBOxmo9F03do0
         vLUSI8tOSwPWCp00PJdvG/gzOjNA6O3Qu7LZ0mm8o0UCvwVRwYpiSbdRItz/3yhPhAtv
         TuEQ==
X-Forwarded-Encrypted: i=1; AL+hErH5jBT7D/H56alNMBmzNZgfYySN8n++E0WQ2gJDWfSNx+xZ8PW3q4Be14z234JJnY2E33UuaHHdp7M=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+5ovNZJ6n9Etw5Dfs1y66aORtfJmXlxGLDrHUijFGmkZQOH+E
	nyEvr6OH2vT9efn0stIMIvRa0FSgdmeCUxBtXrlU8QpRYfJnBnFIPBtG
X-Gm-Gg: AZFdTZc+C5yKl+8YAFefX320tpEw0UU/ZVP89CEgB5sWIa4xtAGItYmZdY0W8ztdXxB
	id9A02UlxkU8u37Yc3zfDIRSlynLSFgq+JR2i3Mmuhx6vyxeASgeoWAfkyIYeA0SU4WTybY86AW
	F8v4DwdJeFINbJU3WeGcLo1sVzUrh0i93tmTQwYDe8bLTTSo+mzfwJaewh4c1ExGtr0PWuEqYnb
	XkTUWmOarQ1nBhxiEv2gOx9B6O4o7yk0PqseOxjlwyWEQjJGz6rGMLkkRFm+M5FBovSPnW3dipa
	RD2/MX5i6R0C/IwCb8Myg3jD+gVw2Gf6Imyc/YNaeasN8CmHyOBKRKfN5n1thtU9jMYdB+/2MKM
	Rd1EB12SIdySneCZOGqQJHAgFllqi7Rf/F6ZGGHfKyU3BpOrhVE5JqJ7ot8yNN9AGnLfM95+Eb8
	WktSJAq19YQg/PDqEsHm7YYx1QFkKWMM5UTfPnrqvZdxnaT/rGvAxBt+oIWV2Mev95HTcQa4Dns
	iYOO2rKg8yvm6znML5UH91EIA/R3LScx344PzlGtdth+Ezx0wDL3XKl90zva6u52l6IZ8kyQVU/
	ZqzL2WXB4S7qTit3zDt2/HUKqfjG7jzFkl6vn28lF7UM2UgHbGfg2uBtjklvk8uwN+dfGieKcXw
	Ko0W4s2Hxeg+fka+8BRwILwLKfFxjdA==
X-Received: by 2002:a05:6000:386:b0:4d3:3bd9:9b4c with SMTP id ffacd0b85a97d-4e049d9f295mr5410534f8f.30.1796825767282;
        Wed, 09 Dec 2026 06:16:07 -0800 (PST)
Received: from [172.24.138.145] (ipservice-092-208-244-106.092.208.pools.vodafone-ip.de. [92.208.244.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm6163583f8f.35.2026.12.09.06.16.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:16:06 -0800 (PST)
Message-ID: <fd9494e7-40d4-4782-967e-dba59a000f0e@gmail.com>
Date: Wed, 9 Dec 2026 15:16:06 +0100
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
Subject: Re: [PATCH 02/18] dt-bindings: iio: adc: ad4170-4: Restrict channel
 inputs to valid codes
To: Conor Dooley <conor@kernel.org>, Janani Sunil <janani.sunil@analog.com>
Cc: Marcelo Schmitt <marcelo.schmitt@analog.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Ana-Maria Cusco <ana-maria.cusco@analog.com>,
 Conor Dooley <conor.dooley@microchip.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org
References: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
 <20261203-ad419x-release-v1-2-18578ab50524@analog.com>
 <20261204-unlucky-semicolon-28968a3f3301@spud>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261204-unlucky-semicolon-28968a3f3301@spud>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/4/26 18:44, Conor Dooley wrote:
> On Thu, Dec 03, 2026 at 04:19:42PM +0100, Janani Sunil wrote:
>> single-channel and common-mode-channel select the CHANNEL_MAPn AINP_N
>> and AINM_N inputs just like diff-channels does, but they are not
>> constrained at all, so any number passes validation. Likewise, the
>> adi,excitation-pin properties accept codes 9 to 16, which
>> CURRENT_SOURCEn I_OUT_PIN marks reserved.
>>
>> Apply the diff-channels constraints to single-channel and
>> common-mode-channel: AIN0 to AIN8 and the special inputs 17 to 29, with
>> no DAC output on devices without an integrated DAC. Restrict the
>> excitation pins to AIN0 to AIN8 and GPIO0 to GPIO3.
>>
>> Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
>> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> Doesn't this just get mostly undone later in the series?

Patch 17 does move most of those constraints. It keeps the same limits for the 4 input parts and allows AIN9 through AIN15 and AINCOM on the new generics.
Patch 2 has been kept separate so that it can be backported on its own. For example- the existing binding accepts adi,excitation-pin-0 = <9> on the ad4170-4, even though the part does not allow this code.


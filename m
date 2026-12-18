Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587660;
	b=tMmlqhq0BqXEEjyuDBf0HDPDpUMqtiAjIVzpfxqPV0Mr58EqK/XEanEL4UdXiDA7i/BY
	 unDVF2lnE0nlo+suZCQlhb+Nj0kchBWyrfLqDcrvlq81uBuze1VuVmZ6vm3H9AYefZ60+
	 z3PiwiPMoq1q7Nz9bFFLjRN4r55NkW1TIEuVz1r8FV9lHydrS/trlW/IhwAXE7HUi0Zec
	 G0+bLf5/DxKvVWFnvFrfyPXQCWdrlE4NKo8WQbCPrMWqslB3a1eP2hCko6q8Ix6uxrD5T
	 G90wxrxgtXoRIA2pzX8h+xSiY1JOKyXyyB9IB40MdRcmjHwv+hjs/4uXyCVpWC+p7oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=u1xZTBtaDHuqHairu2PKB6iKRXrD11ZMFB1dtgyXejM=;
	b=Qe0fvRe041wej0UvGPaU0b0dtAH+K54+bvq79qPfQIpgfRedatWc877DeyxMwmd86ogi
	 ECJKWPQk3G9cM5ApA5tu2ceHBFv+NwrXFYtlUr/qQQIaH77M8WRpeTnPA0Pma4c9fOG+P
	 rY3rPujqFUjcOkR4FOvBSSJ6Z27zYtpRy4z4yQrFjBbD2ivkaq8l8ncqUyRGkN2XV1Eog
	 l1UA1BmBgsVYkf0tjKiDYwetqkO+rQaOgDlcb9+GTfJfZEwof5C1DBODQnPT0m6+xoPew
	 fxpj0nTjiUc9zmC08ZJ9TSfwfSZ+0Opmi9FKydHO61oztq9fsyecm0YFLZgczvJ886w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SncCOUmj;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64ED3606A690
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64ED3606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SncCOUmj
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so1721064e87.0
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 01:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797587657; x=1798192457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u1xZTBtaDHuqHairu2PKB6iKRXrD11ZMFB1dtgyXejM=;
        b=SncCOUmjnlNHXe+u1DKPiWLoLx//8DRVhGu9DkXDrsjEfibciFhUiO/p8UDGl3oLyl
         qchjExtbe4ozZYsupd4hucKiDTIJLnd3Bk+NSvlkD3bCEfn+ekPjQ732bPBNsGHI/f+a
         27FSgtozYmfC5arIIHs4fDhW8UOV5ygkmRnlHQlgQ6q+HvjjohCdMRQLrpZY/WqyWld/
         B3W8P6iPU+07HfDoxzZg67LpuPjwA/euvqw5VacNlnHcQhE0YsUgAPzc36PdptweZatr
         QgahSFoknRI+2AjS3D7rc10A/u57nLQnKXJj8zlUvOdZC3v/NTUVpaQKFLWe2kC9hQ42
         sLLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587657; x=1798192457;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u1xZTBtaDHuqHairu2PKB6iKRXrD11ZMFB1dtgyXejM=;
        b=hJjSFHS5PlUIyuS51uj3w7XCWYm+Km31u4/XQQcVykxn3KIxg/RKmBxqoF4mZrhSpB
         I85vqLHBmo5MCc+cm73ggoPPux04PeI0XTPG1iJOeqRPCxO3stlkVgmPmZQfen/53E8E
         s24PLNxZ3IQG3/Hd+R7hRe7PipWCYFL+pkc5xq1c4TaitXf1og0LhjlSGrPhWGnvJ8cT
         vaDxcz1tO0hwxFn5tHudVuWfMgkZm7HxMUFLkxXRj+KN7nM/NIYCoXYwaEgnMxhGci86
         lAYlcahrjxMSey2Xd9YnMCgvNa9P1tz3JTE/rj7TW93zQMka9nDlRloLOJZju2AWcdLa
         1WkQ==
X-Gm-Message-State: AB4q+uFLUU+c261uy/I2Hn25ynd1gOlBISvCvV97rrUrqsrn6jLQKtxW
	Rfi++lRz2+HxeffLSkYswx4SQmY3kl0i38c4rBs/a75XUdChdetFNZ0P
X-Gm-Gg: AZFdTZdbN+KN3Kseoz/Nymap5uaoYzR9a6KLxsISpw6j/pdI1hnpdwIZId8I9AJxO09
	4KCd5Zm6KU2e6z5qZb3HhLlLAn3/7IixpDtXECGWrR8XHLUepG/tdHx0CYDUzW0WLZPpdER03LN
	2rfLJqMOFihY0SYmii80ESB0Op1v7Tohccj2MSn1TEcmo9t8jQFYP0ufiUAlyErzvUBzo5moqUb
	A+WDtw5/fx0HSgdHgy6hbmFRhWO2TF8POI6ne4z12gvUOU/9cC37UoNL0zM2Rf6gtgRFt6ZVFeB
	9BYFYLwDFHZr1aWx0JZ2M9T+CXgxnZdVZ25k1/c/TWrb7SVILHw0B43y9bsf2DwLqh+fEfJRibd
	US+Q0lsK1E05ecbobBxrzx2wALuQTuaQsuwAuiVmhNMM+kmosfjlIwCdB5hZSnM5Q/LJWKd1U05
	vBehMN6TnhLYO8QXNiiyGflJEoJ4V7vlDxZtcGsL42tN8Voxia3hGuqN22ofM77Azj9EdW/NnLc
	c7Cmx9PRUArq+9a66sr5sKXVHJuU9yCnfuj0lvXD+kM5O6x+JsMhKD9Eccy+yvGo4yqG3T9UKg6
	5h6DhtzxKNkqQ8QKowhB2eoWdNhTX/r5RqSYiMPSIHke5RdrDABj2O8+lzESauLYV7klXqAfWvM
	Abs/UNIiygbIV+Af/cfpFZ3dIuYEm6k4=
X-Received: by 2002:a05:6512:3d23:b0:5c5:6d5f:5d57 with SMTP id 2adb3069b0e04-5c56d5f5e1dmr390250e87.31.1797587657363;
        Fri, 18 Dec 2026 01:54:17 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56ddf419esm297241e87.7.2026.12.18.01.54.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:54:16 -0800 (PST)
Message-ID: <c4015d64-2df7-47ec-8ff9-c62f6e8c8580@gmail.com>
Date: Fri, 18 Dec 2026 11:54:15 +0200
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
Subject: Re: [PATCH 2/4] dt-bindings: iio: accel: kionix,kx022a: add
 KX120-1089
To: rva333@protonmail.com, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org
References: <20261217-6768-kx022-v1-0-490d0ccd4c57@protonmail.com>
 <20261217-6768-kx022-v1-2-490d0ccd4c57@protonmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261217-6768-kx022-v1-2-490d0ccd4c57@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 17/12/2026 15:30, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> KX120-1089 is an accelerometer supporting +/- 2G, 4G and 8G ranges with
> 2048-byte FIFO, found in smartphones such as Realme C3. Add compatible
> string for it.
> 
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

I am wondering if description could have a table of ICs, G-ranges and 
FIFO sizes. That could make it a tad cleaner, especially if more 
variants pop up.

Well, this looks fairly Ok as it is though, so with Conor's concerns 
regarding the commit message addressed:

Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~

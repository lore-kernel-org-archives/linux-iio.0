Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640305;
	b=ZqrW1+O/Rydax7vZNvCoqQ5pg3K7ogPYliyM2cun8UtHQL3P/WU6zD+4BBohBZXl5/IS
	 YjZuXxjt/T5kIPEYUARMZpKl3kcFB/qBay6ZZXmiSWA+QotLxquM8sqOlapx4EOtGCx4t
	 VJzdmrs9i2J6YG3RjQzhTsI3qRMuyqa7dt4xhCeIUbgY/vEt3eECUyrZJa6O/Iz6pla1S
	 7ontPVy1YAhEmNWjyHD1buyRcY96MpXatDf7LVTqGYWmnb6aBOYAs7uVXkTPW8uXNEqoi
	 1Ty6y7R48ky0CbzFSRAfYu4DgruFV3DlXbxrKbNQM5y0hHoXsCyppoAP7hEW7+ZJ1UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640305;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Reply-To:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SbFE3C4ulNKbEA8UBkYNV2aDxacEydmx61FuMOQgeV8=;
	b=Ds7kBNuhveVbOeqcyfbV5hvQ03NWcrc9tQX9QBqgqmKkV9PYO2LLyndY01uJIrGn72Sw
	 r78XPjG1/HhazEgn9Yhtqb9bYSvjW0L+pWQvu4vY6oTRXjWSsvplGC2b3pQ3iDt6Y2RT6
	 C4NUzNnMjjxbjNzWqwgpCDFBev5DHGpyGd+Wgc08TnPgq0c19V+m32NxYM0MhqD0OQXLw
	 FIc03CuZJhyawM+LuZsFw7JqezOiNadU4h/AZNzaLdOGTdDGJunJ8g3OUFHP8nEXc1+oy
	 wwMmOBfCVng065fsSwKmb8uqZTDpk8Ig2xr5mFDg80UJVNN5EPCLoo10W9jok9jdJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LyX4nnTx;
	arc=none smtp.remote-ip=95.215.58.14
Received: from mta1.migadu.com (out-14.mta1.migadu.com [95.215.58.14])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFCA8606A330
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 10:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFCA8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LyX4nnTx
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QDV8r3uGFYk6WQycUW6Zxd2Df+zce5jup41FIMim5dM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796640302; v=1; x=1797245102;
 b=LyX4nnTxVGu9iIv6Jfz7O2EN5kYEKeFdcOrasaPZr/rngBIOqRw2cX10qBLlmDp07d7TC+d7
 Hf+D7+vdj3rGuySq7zrlfMecvoiuZU15AvToEAjgHhsLm23ydd7twIOG12P/GOwMhA1pUgkIiBX
 0pFU7ESRhh8yQnqEgQzkJ4WU=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2cb87e96e6295ac9;
	Mon, 07 Dec 2026 10:45:01 +0000
X-Mizu-Trace-ID: 2cb87e96e6295ac9
X-Migadu-Flow: FLOW_OUT
Message-ID: <2a4eee6a-7958-41f3-9299-a36074c4048a@linux.dev>
Date: Mon, 7 Dec 2026 12:44:59 +0200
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
Reply-To: mazziesaccount@gmail.com
Subject: Re: [PATCH v2 2/4] dt-bindings: iio: dac: Add ROHM BD7971x
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 Jonathan Cameron <jic23@kernel.org>, open list <linux-iio@vger.kernel.org>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <f1269fd5a90b6b826210cf2f05e62cbf3ac44da9.1796635514.git.mazziesaccount@gmail.com>
 <sashiko-outbox-253734@kernel.org>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <matti.vaittinen@linux.dev>
In-Reply-To: <sashiko-outbox-253734@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 11:48, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: iio: dac: rohm,bd79703 allows vfs-supply on BD797x0
>    and BD797x1
> --
> 
> commit 46a423f07bec1edbb1b22fa33bc3e8483542d330
> Author: Matti Vaittinen <mazziesaccount@gmail.com>
> 
> dt-bindings: iio: dac: Add ROHM BD7971x
> 
> This commit adds compatibles and documentation for the 10-bit ROHM
> BD79710, BD79711, BD79712, and BD79713 DACs to the rohm,bd79703
> Devicetree binding schema, and requires vfs-supply for the BD79712 and
> BD79713 variants.
> 
>> diff --git a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
>> index 1ec44e62f50bf..4a37c7c39789f 100644
>> --- a/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
>> +++ b/Documentation/devicetree/bindings/iio/dac/rohm,bd79703.yaml
> 
> [ ... ]
> 
>> @@ -57,6 +67,8 @@ if:
>>           enum:
>>             - rohm,bd79702
>>             - rohm,bd79703
>> +          - rohm,bd79712
>> +          - rohm,bd79713
>>   then:
>>     required:
>>       - vfs-supply
> 
> [Severity: Low]
> Should this conditional also have an else branch that disallows
> vfs-supply?
> 
> Because vfs-supply is declared under top-level properties, dtbs_check
> still accepts it on rohm,bd79710 and rohm,bd79711 (as well as
> rohm,bd79700 and rohm,bd79701) even though those variants have no Vfs
> pin.  Adding an else branch with properties: vfs-supply: false would
> reject invalid nodes that specify it.
> 

This comment seems valid to me. It is not directly related to adding the 
support for bd7971x -family of DACs though. The comment is true even 
without this patch.

OTOH, the patch 1/4 is already an unrelated [to adding the bd7971x 
family] binding fix, so I will include also this fix if there is a need 
to respin. Else I'll send it as an independent fix.

Yours,
   -- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982351;
	b=oPhzz3MEhR8DCP5J+P4taPL3wyKPmTNAtQai20Nqkyt+SkZ+yQDUImlP0U5wNmvoni7Y
	 4ISCe0TCYorLHQKT9lYRwdFM4dRwIFt+1XzPcpRUXPotKZbjCSQgoXXCT7QxOd6KV5e/I
	 5BH6pYKdR4OwyE09K1E1uL2O/vkzPZ9ZByFDTZEjQxRycbYeftCpmfgrBO8gf8m6vg1Ni
	 aOB6g/SnkTcZZRwXY+UgUrj4E8Nuld9XR5NuAz0qjLyg13YWZmbVuF5kQ9kXJEnMO5OxD
	 G7kaN2D9HeNLj1YA2glD2CM046eZd2/DfSXBlJ8pcjpjPp6skUK6exXDKWk0K7ILBvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982351;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yw7GrJyHNQv22Px1BPYKlHNmYk88G9Y9MliY4qB/sWo=;
	b=haVf63fDBZBCmfpTHS9o8UDnVTqhsrpGmeipHcbfupvoQHS6Z4FUAtPPot+ghA720FET
	 8raPJy/hIXjUchnAhsawnqHIyzS6nneu/b8gasUgKT5oguiM9cDXQFP2jEypq8boKCPdA
	 6jkpNMussSsqrRxMPRu9bPV26bjyDcWiMSwqZopuC1cs9ZsUF+SsYORS8Eg2lBFP8lmYM
	 VyGVHWPGGb10XsQyVvgYs6hJwASIbbUVEJ2WbJd6bQtr+5VO3i5s4/THQl5AsyZSqid0Q
	 U/7QFVDjJA8NxuCHyJrzOiymQWXEg3zR2xf9TWjBVL5bqx5UJzNvjhn936AiTxOAYXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mp9zEG7y;
	arc=none smtp.remote-ip=91.218.175.22
Received: from mta0.migadu.com (out-22.mta0.migadu.com [91.218.175.22])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144ED606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 23:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mp9zEG7y
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EacO7mvuIM2otAAgscUjre1ttFBrVkOmlt/Cud7OhWA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797982348; v=1; x=1798587148;
 b=mp9zEG7yJXudF8Fg4CrC5iq803wFacgyx94+XT0cbmWN+4yyiBeD6nV/D31osuqtPNaoVI+f
 gtkuVtl8R0qJI6V+dzBVM7LtZMtbsBwSiXzUD6ATbi7h0E2m0UfY45BTQk05Owe84DcAJ6V/CzI
 l4COFBYksVZoa4vge7UWqcIc=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bdec787f1c3fa6da;
	Tue, 22 Dec 2026 23:32:27 +0000
X-Mizu-Trace-ID: bdec787f1c3fa6da
X-Migadu-Flow: FLOW_OUT
Message-ID: <af102cce-2fcc-4d5a-a9a1-3ca9cf38830c@linux.dev>
Date: Tue, 22 Dec 2026 23:32:26 +0000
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
Subject: Re: [PATCH] iio: chemical: scd4x: cache measurements to improve
 performance
To: Joshua Crofts <crofts@kernel.org>, Roan van Dijk <roan@protonic.nl>,
 Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
References: <20261221203137.5924-1-vadim.fedorenko@linux.dev>
 <92de00b5-b6b5-4377-9a80-c13141089993@kernel.org>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <92de00b5-b6b5-4377-9a80-c13141089993@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 22.12.2026 08:27, Joshua Crofts wrote:
> On 21-Dec-26 21:31, Vadim Fedorenko wrote:
>> SCD4x sensors cannot update measurement values immediately, and it takes
>> up to 15 seconds to sequentially read all 3 values. Actually, the sensor
>> returns all values in one command, but only 1 value is consumed at once.
>>
>> Cache all values for 15 seconds to avoid extensive readings. The basic
>> usecase is to report last measurements to sequential reads of channels.
>>
>> Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
>> ---
>>   drivers/iio/chemical/scd4x.c | 23 ++++++++++++++++++++++-
>>   1 file changed, 22 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/iio/chemical/scd4x.c b/drivers/iio/chemical/scd4x.c
>> index 23a326fb62a7..63f5e851017f 100644
>> --- a/drivers/iio/chemical/scd4x.c
>> +++ b/drivers/iio/chemical/scd4x.c
>> @@ -68,6 +68,9 @@ struct scd4x_state {
>>   	/* maintain access to device, to prevent concurrent reads/writes */
>>   	struct mutex lock;
>>   	struct regulator *vdd;
>> +	/* time of last readings in jiffies */
>> +	unsigned long readings_jfs;
>> +	u16 buf[3];
>>   };
>>   
>>   DECLARE_CRC8_TABLE(scd4x_crc8_table);
>> @@ -317,13 +320,29 @@ static int scd4x_wait_meas_poll(struct scd4x_state *state)
>>   
>>   static int scd4x_read_poll(struct scd4x_state *state, uint16_t *buf)
>>   {
>> +	unsigned long readings_jfs;
>>   	int ret;
>>   
>> +	readings_jfs = state->readings_jfs;
> 
> Please add jiffies.h to the include list.
> 
>> +	if (time_before(readings_jfs + secs_to_jiffies(15))) {
> 
> And this fails to build. time_before() takes two arguments.
> 
> drivers/iio/chemical/scd4x.c: In function ‘scd4x_read_poll’:
> drivers/iio/chemical/scd4x.c:328:59: error: macro "time_before" requires 2 arguments, but only 1 given
>    328 |         if (time_before(readings_jfs + secs_to_jiffies(15))) {
>        |                                                           ^
> In file included from ./include/linux/delay.h:14,
>                   from drivers/iio/chemical/scd4x.c:16:
> ./include/linux/jiffies.h:134:9: note: macro "time_before" defined here
>    134 | #define time_before(a,b)        time_after(b,a)
>        |         ^~~~~~~~~~~
> 
> Also, please check Sashiko's reviews for some more subtle issues.
> https://sashiko.dev/#/patchset/20261221203137.5924-1-vadim.fedorenko%40linux.dev

yes, dunno how that happened, but the old version of patch sneaked into mailing
list.

in v2 I'll change to use ktime_get_boottime_ns() to avoid problems that Sashiko
found for 32-bit platforms.

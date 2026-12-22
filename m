Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982479;
	b=wWwGZ8VPsbD4K7hVKdzRCLqIKShIBCDHYv7YGY3q5JWtwQSMYtzC80Jbo0rHvTLYtkga
	 ZdXCZUZUAbaKPFN+SCHF88+8VpmO50jos1aJOBqP2AHg6i7PKd4ReR2rCO9oH1yAbd9BI
	 fTgR64HnU6b9h42ik/Af0o3Tw1nWJL/tKpWAOa2+IX3i+3ZmJpr94UChVMYJVHjY24ciM
	 cIJ+5VOiHRt5R+Fs2ph8jG5JSko07jBlfXjjBu3wgtXzVfvvy9utaE3ORcHqVsY9dhJ/y
	 /KwseyDteM1m1SVwgeRL9+v8PxCCuzwjt2+O2Xhvfc8pxxVsLWM/oYepj4HjApZqlrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982479;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ujcwMeCX5TKXn+vx4tOkES999miZAq9A3zgaBdUHh9E=;
	b=t11tQQr/PzJP2/OOBhM/2PNpCuDs2myXGjPSutSAyW97zPgNq4Icxp0r398Q6X6C8j4H
	 3BXz/ZivRwlTWm9zPN202YIQtAJHV0iCV6f3xYv8AFCBpea9ZpgmbVRTjKMeklHBlrZoo
	 4AYccPa5LjGPEkZkFtLwJJDOm/gM0L/HSz1bjbOReqg0xavQb9PuQvD3UTiWYw4B5XS2w
	 Cw5xsSgCuiYSEsJnHnEH9fOBHowoc5jj0wC+j7aUbBoJNXZN1fAfV6U6G0sIbGolMMPo1
	 BFkReMbt4EWtpkESmESSaGdecxGshiR2v+QHq1K3/+HrYjWMskOaEPL//l90SPs8xrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KQikoUWq;
	arc=none smtp.remote-ip=95.215.58.7
Received: from mta1.migadu.com (out-7.mta1.migadu.com [95.215.58.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044B3606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 23:34:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 044B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KQikoUWq
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=49cQDeo0GNqSY2U9pi7oI07cotphqFPzZLyqPRZkM/I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797982477; v=1; x=1798587277;
 b=KQikoUWqEksih2KGdrncmyeWuJjNj40w3l2cyDim/g2lSsw07jtAYbGO9O9xd3JoxpVDNX0S
 rdkPBige1WbqH3efQntDLBFF8+k7FvUW02TDUH4ukmvbP85T2X/i7nHHd25x2VycGAX6fGNvaca
 DRmKqdAEkxkhTsEVu4atacqk=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2ff47f052be57fcd;
	Tue, 22 Dec 2026 23:34:36 +0000
X-Mizu-Trace-ID: 2ff47f052be57fcd
X-Migadu-Flow: FLOW_OUT
Message-ID: <d54e7170-4fb5-4015-85fd-a4ac00897220@linux.dev>
Date: Tue, 22 Dec 2026 23:34:34 +0000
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
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Roan van Dijk <roan@protonic.nl>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org
References: <20261221203137.5924-1-vadim.fedorenko@linux.dev>
 <ayroLKyhUtuQJ_mq@ashevche-desk.local>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <ayroLKyhUtuQJ_mq@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22.12.2026 21:14, Andy Shevchenko wrote:
> On Mon, Dec 21, 2026 at 08:31:36PM +0000, Vadim Fedorenko wrote:
>> SCD4x sensors cannot update measurement values immediately, and it takes
>> up to 15 seconds to sequentially read all 3 values. Actually, the sensor
>> returns all values in one command, but only 1 value is consumed at once.
>>
>> Cache all values for 15 seconds to avoid extensive readings. The basic
>> usecase is to report last measurements to sequential reads of channels.
> 
> ...
> 
>>   static int scd4x_read_poll(struct scd4x_state *state, uint16_t *buf)
>>   {
>> +	unsigned long readings_jfs;
>>   	int ret;
>>   
>> +	readings_jfs = state->readings_jfs;
> 
>> +
> 
> No need in this blank line.
> 
>> +	if (time_before(readings_jfs + secs_to_jiffies(15))) {
>> +		memcpy(buf, state->buf, sizeof(state->buf));
>> +		return 0;
>> +	}
>> +
>>   	ret = scd4x_wait_meas_poll(state);
>>   	if (ret)
>>   		return ret;
>>   
>> -	return scd4x_read_meas(state, buf);
>> +	ret = scd4x_read_meas(state, state->buf);
>> +	if (ret)
>> +		return ret;
>> +
>> +	state->readings_jfs = jiffies;
>> +	memcpy(buf, state->buf, sizeof(state->buf));
>> +
>> +	return 0;
>> +
>>   }
> 
> ...
> 
>>   	mutex_init(&state->lock);
>>   	state->client = client;
>>   	crc8_populate_msb(scd4x_crc8_table, SCD4X_CRC8_POLYNOMIAL);
> 
>> +	state->readings_jfs = 0;
>> +	memset(state->buf, 0, sizeof(state->buf));
> 
> Why? Aren't they already zeroed?
My bad, didn't check that iio_device_alloc() uses kzalloc(), will remove in v2


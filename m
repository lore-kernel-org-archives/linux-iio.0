Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723998;
	b=vyMzObJGjOFSi/oq5l4DB3WRxhDxPX0wIQu5XyVSXSHNEQQZ151e7cTBXxlCSM2jy99p
	 AlNXfD9YrjSR5newG9ErhgWpFUTlcZwWRNORsOFaiHq1zi/1Q3IzDM+NwXNA6grer4hGo
	 VW9FNHQ3rK3umcRFZsssDzg+Rsu/cs9gGsSlKyc5vGNKrKC9WCJZvEvO4C7mS88HNAYr7
	 LGq+Mu0kmfuZNKITTqMpPn4bo7fervDbI4/1k/LzVoxh1ZOJNuLbHOmawcieoUBfP+PMq
	 fdnmZLhMfqugEhb8ydu9PGKkuCEOiwsDHgOFKzcFSGFD1W6YiT0J56+ucXpcCFeoj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723998;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=8X5SIlRwJoE31yw+sYL6u7nhfGs9PmLys8IrjRzsWQk=;
	b=e+Pnc2UXkfUDNUZot8gsRXOyCsHX2zfdQCfmrm/G9f3XJrd1t0XW0Ln2BMEwdmRq7X9K
	 gUbFTYEx1yNBoyw7ITZj1CQsqphPQ6ndJYYYR9UR2vb128YKNbs//CoJj0qPYcfikSMsW
	 WOtEnOza0PHYlB572v6bPcf8CG9oJJT6deq6QFZB+9Gvd74JlCf16Uf9rhBwKkrCMD55i
	 Q2vrjQeGv+hmoJ2LOnAx+shWnCHnh63xZ+SB24ZY91dBvnN8TvaYulldRlN4yUybgGmpP
	 i4kowTdHLl8/hU34bh1wZNhxYTDTLuKGwQdQv3LhvDrN+ZxkpEI1sIG605SDlywEEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WrMWDTom;
	arc=none smtp.remote-ip=91.218.175.12
Received: from out-12.mta0.migadu.com (out-12.mta0.migadu.com [91.218.175.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB6C606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 13:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WrMWDTom
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ost47zJPhWHIYFxQwXHND4tWefLR0FTUU4osFNqwNlU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798723994; v=1; x=1799328794;
 b=WrMWDTomoH7UPl3AV6Iw7nn08O2hln/J3lCVOzYYpOi9O9SGxBZY8FXSU7sAOAAWrvT07ZQf
 UaDnilQkMk2vDGafhr146hGao1qQPrUeW1xkixs0qmTyBcv5ihCH4Tf2XsZ5dq5X7C1mNb0syXP
 8XhnrMkCNNbbR/L4Pn9l6gns=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 631b478c8c4d3c22;
	Thu, 31 Dec 2026 13:33:14 +0000
X-Mizu-Trace-ID: 631b478c8c4d3c22
X-Migadu-Flow: FLOW_OUT
Message-ID: <17fca70a-9949-4326-bade-3713c95fe52d@linux.dev>
Date: Thu, 31 Dec 2026 13:33:13 +0000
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
Subject: Re: [PATCH v3] iio: chemical: scd4x: cache measurements to improve
 performance
To: Jonathan Cameron <jic23@kernel.org>
Cc: Roan van Dijk <roan@protonic.nl>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
References: <20261228213317.32187-1-vadim.fedorenko@linux.dev>
 <20261229131451.434fc7ba@jic23-hlaptop>
Content-Language: en-US
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
In-Reply-To: <20261229131451.434fc7ba@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 29.12.2026 13:14, Jonathan Cameron wrote:
> On Mon, 28 Dec 2026 21:33:17 +0000
> Vadim Fedorenko <vadim.fedorenko@linux.dev> wrote:
> 
>> SCD4x sensors cannot update measurement values immediately, and it takes
>> up to 15 seconds to sequentially read all 3 values. Actually, the sensor
>> returns all values in one command, but only 1 value is consumed at once.
>>
>> Cache all values for 15 seconds to avoid extensive readings. The basic
>> usecase is to report last measurements to sequential reads of channels.
> Why 15 given you can now read in 5 seconds? (Sashiko pointed me at that!)
> 
>>
>> Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
>> ---
> 
> There should be a change log here. Reply to this email to provide one
> rather than resending.

Yeah, forgot about it:

v2 -> v3:
* change the logic around checking last readings time. Use 0 as indication to
   force-read values.
v1 -> v2:
* change jiffies to ktime_t boot time to avoid stale data readings after
   suspend/resume and empty reading right after boot on 32 bit platforms.
   Based on review from Sashiko.
* explicitly invalidate cache on every CMD_STOP_MEAS/CMD_START_MEAS and
   on every interrupt trigger



> 
> One comment inline + a bunch of stuff from sashiko
> https://sashiko.dev/#/patchset/20261228213317.32187-1-vadim.fedorenko%40linux.dev
> 
> Beware of the locking suggestion. Setting a flag that indicates invalid
> data as suggested for the other case below would be simpler.

Locking in suspend()/resume() looks like a good idea, but needs a bit more 
thought.My understanding is that there should be no trigger during suspend(). 
Trigger
irq handler goes goes through normal poll procedure which sends CMD_START_MEAS
and prevents actual suspend.

I believe that the better approach will be to disable interrupt and add mutex
locking to serialize access to the device. I'll add this part to v4 if it's ok.

Other Sashiko findings:
- comment about jiffies: yes, have to replace it in v4
- 15 sec vs 5 seconds: yes, I'll change it to 5 seconds as it's update interval
   for periodic measurements in "high performance mode"
- CMD_SET_AMB_PRESSURE can be executed in periodic measurements mode, but values
   will be adjusted in the next signal only, that means with 5 seconds cache
   interval it's ok to keep cache
- "Also, scd4x_trigger_handler() already fetches all three channels at once and
   does not need to go through the cache.": I disagree here. It's still good to
   cache values which were fetched during trigger interrupt as there might be
   sysfs readers as well.

> 
> 
> 
>>   drivers/iio/chemical/scd4x.c | 26 +++++++++++++++++++++++++-
>>   1 file changed, 25 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/iio/chemical/scd4x.c b/drivers/iio/chemical/scd4x.c
>> index 23a326fb62a7..6db8b648d049 100644
>> --- a/drivers/iio/chemical/scd4x.c
>> +++ b/drivers/iio/chemical/scd4x.c
>> @@ -28,6 +28,7 @@
>>   #include <linux/string.h>
>>   #include <linux/sysfs.h>
>>   #include <linux/types.h>
>> +#include <linux/timekeeping.h>
>>   
>>   #define SCD4X_CRC8_POLYNOMIAL 0x31
>>   #define SCD4X_TIMEOUT_ERR 1000
>> @@ -68,6 +69,9 @@ struct scd4x_state {
>>   	/* maintain access to device, to prevent concurrent reads/writes */
>>   	struct mutex lock;
>>   	struct regulator *vdd;
>> +	/* time of last readings in jiffies */
>> +	ktime_t readings_time;
>> +	u16 buf[3];
>>   };
>>   
>>   DECLARE_CRC8_TABLE(scd4x_crc8_table);
>> @@ -114,6 +118,9 @@ static int scd4x_send_command(struct scd4x_state *state, enum scd4x_cmd cmd)
>>   
>>   		/* execution time for stopping measurement */
>>   		msleep_interruptible(500);
>> +	} else {
>> +		/* invalidate cached values on stop/start measurements */
>> +		state->readings_time = ns_to_ktime(0);
>>   	}
>>   
>>   	put_unaligned_be16(cmd, buf);
>> @@ -317,13 +324,29 @@ static int scd4x_wait_meas_poll(struct scd4x_state *state)
>>   
>>   static int scd4x_read_poll(struct scd4x_state *state, uint16_t *buf)
>>   {
>> +	ktime_t readings_stale;
>>   	int ret;
>>   
>> +	readings_stale = state->readings_time ?
>> +			 ktime_add_ms(state->readings_time, 15000) : 0;
>> +	if (ktime_after(readings_stale, ktime_get_boottime())) {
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
>> +	state->readings_time = ktime_get_boottime();
>> +	memcpy(buf, state->buf, sizeof(state->buf));
>> +
>> +	return 0;
>> +
>>   }
>>   
>>   static int scd4x_read_channel(struct scd4x_state *state, int chan)
>> @@ -672,6 +695,7 @@ static irqreturn_t scd4x_trigger_handler(int irq, void *p)
>>   	int ret;
>>   
>>   	mutex_lock(&state->lock);
>> +	state->readings_time = ns_to_ktime(0);
> 
> Why?  + in theory time 0 might occur, so this isn't a good way to indicate
> invalid timestamp.  I'd add a flag alongside the timestamp for that.

It was clear indication. Even though time 0 can potentially occur, it will only
trigger read once, and looks like it's harmless. Though I agree that with more
reasons to trigger re-reads flag will be easier to implement.

> 
> 
>>   	ret = scd4x_read_poll(state, scan.data);
>>   	mutex_unlock(&state->lock);
>>   	if (ret)
> 


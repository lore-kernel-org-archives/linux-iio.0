Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285482;
	b=Re3q2pzN/p3uPBe9XKQ2P23kNVulaoO9soOOjI96SPxUm0cJAgd5hMPbs+89CYryMNj3
	 TZmnzcqjOPWkhlS0TFuCfMcA4BLAYo3094HyjWjC2RtFebt3XkXpS21fHEvM7gZDOhmVO
	 iM62qW7x16rqqwwPPlaqebUkic577drhv8bBR8tXgJOTPZQ59NW3Sjm5vWOFBSaCl+Us8
	 oJQaJ01DzDkctun06FrD3mr3mZWiNbOaApSqtXmybawsGdor5e905FVUCyi3vV39H5YKz
	 dT+GbLpM+srXj2AW9l/AtF7WqIkkOnTqGXxICGPOL4I0aDCDBkLHULNAl82lLxiI1hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9sSTgykk5SHC3opGPKLY2nHGOUaKod6dd6x+PExezXs=;
	b=b8OEuSZ23zYGCdKy/d7kdGmII5yZisra12HS1pvxMEffVzGWA6Gq6d/Opai5s1vHlUXP
	 a+tPzMywgRLRGyDQpQqBajczazjnsdgAemqxugBfNlwWFdo30f/s/yLiuHXmGGf0G7bi3
	 0rmM2CDP0N9yCds8qWNJj/SVr5y+me1X1EHhGrTiYu5GwmNAsHGBRCyxc9vcvvxIu97iM
	 OQHu6nfUFoD1r+Q8W5S21dijgqyU6kTl1f0hjL0nS3izA+izFUfXJ47O07RzxJqW7/V1M
	 CHmWDJ3MFbge80XaQKsXWf584ww5Uvnj7pYiDVB/OEksE8/lqYFiPpaOG51/SCwOkTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSlM7isS;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25722606A322
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 08:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25722606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSlM7isS
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so6414811fa.1
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 00:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796285480; x=1796890280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9sSTgykk5SHC3opGPKLY2nHGOUaKod6dd6x+PExezXs=;
        b=OSlM7isS3c+2YuHtCan+W+COoNcFwEqcB7H1Nk/VKrfjHQOqSxPZVlPcKuJGXNGt56
         zkogMFm0rGzUple7toCEuVOIqwpcPysZ7YN5qROpjQRzeauao8v/Q23Tgzi6Yl9xihG1
         YjKrkSlmdn02Jg8b/O0CkgRm1CeBNwpi+eVsyuV1bZ1PltyfBz2vnSOH5QIj6wdYNabI
         Wq2gisAwGuGNx8TT9QTdMqLjTTt+OL2Ht/hPZtTbscFs7F6EY4+uWZL8L3LnM/FWEB7A
         Q+qWGHCAoOS/Rq1FIs4TL+aGfU16yi5PXoLC07MPF1HqfQ4AwXRnTPaho25zLaXw3IwR
         e+TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285480; x=1796890280;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9sSTgykk5SHC3opGPKLY2nHGOUaKod6dd6x+PExezXs=;
        b=zgIlON7jvNCCffddeGbFTk/iRbNZFamafu16jsWqq9pNpVaXlDPaYKcVr1w7M8h+aG
         v+Bq3QjWzhVEfaev34T1kf8rOu33LCwX64ABctLQEK0wgAPFx9Ldg6LOh21LgRIB+11U
         F6UVDBFUIenIev52084FLF8Hph1szk4xA0+WZnvpiYPz4XLE369pXy2mGApHL8K4zgtJ
         9fVUTd4j8iKBBk6L/4P+MhEinS1xw6YeSZNelfJlJhVsszTSqU6TAOGn5Mxfepcz9aFP
         hJJiPhZjl0tpSM+IckvDuHrJXQvAVE5OceD88hee429q8eJY4ZZpl2yjrsYlYZrTULAB
         eSHw==
X-Forwarded-Encrypted: i=1; AL+hErFd21bCJipVy+I8gYXWtJYevXSGzWsukuHw4K7Zj3V4o37Fucybm5gMpDUxf3+2POalAF4mDmL/iNs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7SHVhUyGumhIOwY+VLRHLJr2cz9jEHW030FQIPRjwX61//O8l
	mnKeTS3TbGifqWgArd8ZRSIRVImApb68HTiO1qWj1Q7+wvr+bUGPNG/w
X-Gm-Gg: AZFdTZd7pAsBBZXnaAdg/aSXOyjldC3visftC0HYmmzFhg+WcqzyxkuMZAk0ZqRBA9L
	IhmReIUNaqcC5na4UPSCDu29S366Y3B+1tgnPx/pDgyEC6ja055U32FEff/vJzqIv7BcHdW5C7s
	jeP2bHUIQlByhA65Qwq2sQBT47onr4x65MDerTXtcTUHe/7QEw03m04Ks39TdRgAiwlIQwRqFSs
	CHZwEb8sgAoME64nHUHyqoIQPZSXHj00lGYmrLu0o8y0Wd13yw9HTeXMZcD8UQ9ktY/+wnL+/81
	FM5fKCHqar9YLDwisgLeS8g0Nr7N4sf6LGiOfh1HZ7MuCTCkVA6Dwvku3Szg95N3Et1pwxfgudy
	0lwH1jicFzVF2beb91QxMujiXbBI8A1IjetJrM7AO0KFQaXqXYzRwn7aeO2Y4TwJIixy+tpFAb9
	zoVpj77fbfT21RWamTBtbrWT7VoQwMiXBVPCTAfCzNvtPBhUMhylLzOygY4uPO43DuPIi14BSXY
	/SLwlsL1/VH96LXo2DnF2QFg7xOHT77LBxn60X42SnYTyChuBHUQHXiGCUfb/jsBA530I0YC63t
	MUJxNfKYYZNzX4ksgARioeVy8bWx/PaUt5NSxdB1dSNTpWcbZiwFGTXRPcWg+A23tZFxEDvBDuX
	deBDAAQMC
X-Received: by 2002:a05:6512:6c5:b0:5c1:56f6:2e78 with SMTP id 2adb3069b0e04-5c37994bfc8mr236964e87.24.1796285480137;
        Thu, 03 Dec 2026 00:11:20 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0776edsm10737139e87.73.2026.12.03.00.11.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 00:11:19 -0800 (PST)
Message-ID: <506f1cd1-94ed-4751-b558-40b206bdbe51@gmail.com>
Date: Thu, 3 Dec 2026 10:11:18 +0200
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
Subject: Re: [PATCH 16/25] iio: pressure: rohm-bm1390: only return IRQ_NONE if
 data ready is not set
From: Matti Vaittinen <mazziesaccount@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Tomislav Denis <tomislav.denis@avl.com>, Matt Ranostay
 <mranostay@gmail.com>, Abhash Jha <abhashkumarjha123@gmail.com>,
 Petre Rodan <petre.rodan@subdimension.ro>, =?UTF-8?Q?M=C3=A5rten_Lindahl?=
 <martenli@axis.com>, Dan Murphy <dmurphy@ti.com>,
 Sean Nyekjaer <sean@geanix.com>, Tomas Melin <tomas.melin@vaisala.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>,
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dixit Parmar <dixitparmar19@gmail.com>, Stepan Ionichev
 <sozdayvek@gmail.com>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 Joachim Eastwood <manabian@gmail.com>,
 Tiberiu Breana <tiberiu.a.breana@intel.com>,
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>,
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>,
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org,
 linux@analog.com, Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
 <20261129-messing-fixes3323-v1-16-f01aa73aa628@oss.qualcomm.com>
 <6d2e75b8-2711-4144-911b-82a10751a08e@gmail.com>
 <20261130234510.35cb704c@jic23-hlaptop>
 <c10586c1-bf70-42e3-91cf-151e862834d8@gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
In-Reply-To: <c10586c1-bf70-42e3-91cf-151e862834d8@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 02/12/2026 18:01, Matti Vaittinen wrote:
> On 01/12/2026 01:45, Jonathan Cameron wrote:
>> On Mon, 30 Nov 2026 13:03:23 +0200
>> Matti Vaittinen <mazziesaccount@gmail.com> wrote:
>>
>>> On 29/11/2026 23:06, Jonathan Cameron wrote:
>>>> From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
>>>>
>>>> bm1390_handle_trigger() returns false both when the status register
>>>> shows that data ready is not set and when reading the status or the
>>>> pressure fails. bm1390_trigger_handler() then always calls
>>>> iio_trigger_notify_done() but returns IRQ_RETVAL() of that result, so a
>>>> read error is reported as IRQ_NONE even though the trigger was handled
>>>> and notified.
>>>>
>>>> Only return false from bm1390_handle_trigger() when data ready is not
>>>> set, treating read errors as handled,
>>>
>>> I don't like this because, if we have a permanent error on
>>> bus/controller preventing the read, then the IRQ is not acked from the
>>> sensor. This is specifically why the code returned IRQ_NONE if read 
>>> failed.
>>>
>>> With the IRQ_NONE, the "IRQ storm" resulting from un-acked IRQs will
>>> trigger the 'safety mechanism' disabling the IRQ from the host side. On
>>> single processor systems (which are admittably getting rare), this can
>>> be the difference between completely unresponsive, not debuggable
>>> device, and a device which hangs for a while, and then spits the
>>> "disabling IRQx nobody cared" print which is a strong hint regarding
>>> what's going on.
>>
>> I fully agree with the argument for a general interrupt, but these
>> aren't real interrupts  - those are on the trigger side of the
>> trigger /pollfunc divide.
> 
> Ah, right! I only now see this! (Dangnabbit, after I already wrote all 
> the other replies in this post - need to go edit them)
I should have been doing something else, but this bugs me. Yeah, bugs :)

So, I spent this morning pondering and drafted this:

diff --git a/drivers/iio/pressure/rohm-bm1390.c 
b/drivers/iio/pressure/rohm-bm1390.c
index 7a6a16cffb66..470395b7b07f 100644
--- a/drivers/iio/pressure/rohm-bm1390.c
+++ b/drivers/iio/pressure/rohm-bm1390.c
@@ -56,6 +56,7 @@
  #define BM1390_REG_FIFO_LVL            0x18
  #define BM1390_MASK_FIFO_LVL           GENMASK(2, 0)
  #define BM1390_REG_STATUS              0x19
+#define BM1390_MASK_STATUS_DRDY                BIT(0)
  #define BM1390_REG_PRESSURE_BASE       0x1a
  #define BM1390_REG_TEMP_HI             0x1d
  #define BM1390_REG_TEMP_LO             0x1e
@@ -628,18 +629,26 @@ static bool bm1390_handle_trigger(struct iio_dev 
*idev)
         struct bm1390_data *data = iio_priv(idev);
         int ret, status;

-       /* DRDY is acked by reading status reg */
-       ret = regmap_read(data->regmap, BM1390_REG_STATUS, &status);
-       if (ret || !status)
-               return false;
+       if (!iio_validate_own_trigger(idev, idev->trig)) {
+       /*
+        * DRDY is acked by reading status reg. If we use out own 
trigger, then
+        * this is done at the device-IRQ and we can just skip it.
+        */
+               ret = regmap_read(data->regmap, BM1390_REG_STATUS, &status);
+               if (ret)
+                       return true;

-       dev_dbg(data->dev, "DRDY trig status 0x%x\n", status);
+               if (!(status & BM1390_MASK_STATUS_DRDY))
+                       return false;
+
+               dev_dbg(data->dev, "DRDY trig status 0x%x\n", status);
+       }

         if (test_bit(BM1390_CHAN_PRESSURE, idev->active_scan_mask)) {
                 ret = bm1390_pressure_read(data, &data->buf.pressure);
                 if (ret) {
                         dev_warn(data->dev, "sample read failed %d\n", 
ret);
-                       return false;
+                       return true;
                 }
         }

@@ -662,12 +671,13 @@ static irqreturn_t bm1390_trigger_handler(int irq, 
void *p)
  {
         struct iio_poll_func *pf = p;
         struct iio_dev *idev = pf->indio_dev;
-       bool result;

-       result = bm1390_handle_trigger(idev);
+       if (!bm1390_handle_trigger(idev))
+               return IRQ_NONE;
+
         iio_trigger_notify_done(idev->trig);

-       return IRQ_RETVAL(result);
+       return IRQ_HANDLED;
  }

  /* Get timestamps and wake the thread if we need to read data */
@@ -692,6 +702,16 @@ static irqreturn_t bm1390_irq_thread_handler(int 
irq, void *private)
         guard(mutex)(&data->mutex);

         if (data->trigger_enabled) {
+               int ret, status;
+
+               /*
+                * ACK the IRQ and ensure we have data available. Return
+                * IRQ_NONE to prevent IRQ storm if this fails.
+                */
+               ret = regmap_read(data->regmap, BM1390_REG_STATUS, &status);
+               if (ret || !(status & BM1390_MASK_STATUS_DRDY))
+                       return IRQ_NONE;
+
                 iio_trigger_poll_nested(data->trig);
                 return IRQ_HANDLED;
         }

I will run the automated test set on this change. But as I mentioned, it 
doesn't cover much, and definitely not cases like using other triggers 
or causing an IRQ storm by failing bus access. Hence, I'd appreciate 
someone taking a good look at this.

I'd especially love if, someone who knows how/when/by what the 
iio_dev->trigger and pollfunc->indio_dev gets populated, could verify my 
idea of checking if the bm1390_handle_trigger() was launched by our own 
trigger works. I am trying to use the iio_validate_own_trigger() for that.

In a nutshell, the grand idea is to read the status in device IRQ 
handler, if DRDY (our trigger) is used. If this is the case, then we 
should omit this check in the bm1390_handle_trigger() - because the 
status register has been cleared by the read done already in IRQ 
handler. On the other hand, if our own trigger had not been used, then 
we should read the status in bm1390_handle_trigger(), so we know if we 
have valid data.

Does this look like a reasonable approach?

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~

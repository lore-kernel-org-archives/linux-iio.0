Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796713434;
	b=cW0JZ9eJa05t3BrWaD36vTbv8l8dnNYbI0XUc0u2H4DxBItHIfRIm5Ke8KWrq135wqsI
	 wQF5uzQwkNZOP+0TetGJc8qTNB9McTht/eLFwiYfQtB57bEitbx7cIwZ2sN42hPceeSnz
	 F4t3wTX0YNFB2Hh3o2bZsmE34osEfRREHeV/HFhwvB/lnUBbvwnfh1Eqa0aAVm6NogFuV
	 20xpTLZ80QY7n5kZNjre/cba4cLX634P+MDOwJty6rJZehYVlUKH1b0c7TAHS1OL5MJ7J
	 pKDhfzdejjJUyS/ayJsAJON9jnLcyHnBbzoX1RoBnWQcEZqZ3H64ZqqDQbXAaq65MnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796713434;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=fRd5bh+0dde4zmrFm/G9n+CD6arltGeFKUVKmm2nTzc=;
	b=yTPvZdknzqA6m4LA2JO07WZf+NEoscBg6tX6JjDwb81uPn3JwkxfSDeC4JUI9BqMRlOp
	 7qHMCpke9GUzipwLqAXQotA9MUa257GP9ROzLzXSpNS7m8dLpPTbwvTnT9viEYC7hiABH
	 p+SXXDCm26tRyFLLVbz3CqEHc7caF4opzO5pohiy5HXH33KJyQYXQhikQrXpsKOfWJs+s
	 fywJFo+2KdwArGLs5pt5vn5QvHUlwiU6lsSgzEJbsF4eIL6xMPJAt6vGdUr89QukrgDlB
	 8YP03XYngbOoD7XLfvXOuJfC4pLk/AkT8n08mfhmfkygEOkMT6hM+XEh/yVgBsHzWqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=YdaY63iX;
	arc=none smtp.remote-ip=103.209.128.163
Received: from mail-m128163.netease.com (mail-m128163.netease.com [103.209.128.163])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E740606A31D;
	Tue,  8 Dec 2026 07:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E740606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=YdaY63iX
Received: from [172.16.12.74] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 701e73081;
	Tue, 8 Dec 2026 15:03:42 +0800 (GMT+08:00)
Message-ID: <47f2b246-8071-4c5a-a50b-8e9f962b5835@rock-chips.com>
Date: Tue, 8 Dec 2026 15:03:42 +0800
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
Subject: Re: [PATCH v6 4/5] counter: Add rockchip-pwm-capture driver
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 William Breathitt Gray <wbg@kernel.org>, Lee Jones <lee@kernel.org>,
 Amin Gattout <amin.gattout@gmail.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Michael Riesch <michael.riesch@collabora.com>,
 Alexey Charkov <alchark@flipper.net>,
 Detlev Casanova <detlev.casanova@collabora.com>,
 Shawn Lin <shawn.lin@rock-chips.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 linux-rockchip@lists.infradead.org, linux-pwm@vger.kernel.org,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 mfd@lists.linux.dev
References: <20261207123026.2491912-1-damon.ding@rock-chips.com>
 <20261207123026.2491912-5-damon.ding@rock-chips.com>
 <axbZ5LkpUfREBjRu@monoceros>
Content-Language: en-US
From: Damon Ding <damon.ding@rock-chips.com>
In-Reply-To: <axbZ5LkpUfREBjRu@monoceros>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa254771d3d03a8kunm7d6ebb5e2cbca4
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkNMVhodQkhCGh0eTxlKT1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5KVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=YdaY63iXvcHS1jnUoWkoWDc2oN0NbU9MAz1pmX/ZRhV+sfEB2qgFSlRWYA+22hKaG7BORzCQ8j5U9AdavLGRGJeUMWVYFs0PIkmj25fbcLfeFu2WxwZvVunityx8c44OCqFbFkC1Ms34mFmiY/j96QwEnpvlM9n+7NGUg+YTUp8=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=fRd5bh+0dde4zmrFm/G9n+CD6arltGeFKUVKmm2nTzc=;
	h=date:mime-version:subject:message-id:from;

Hi Uwe,

On 12/8/2026 12:09 AM, Uwe Kleine-König wrote:
> Hello,
> 
> On Mon, Dec 07, 2026 at 08:30:25PM +0800, Damon Ding wrote:
>> +#include <linux/clk.h>
>> +#include <linux/counter.h>
>> +#include <linux/interrupt.h>
>> +#include <linux/mfd/rockchip-pwm-v4.h>
>> +#include <linux/mod_devicetable.h>
>> +#include <linux/of.h>
>> +#include <linux/platform_device.h>
> 
> <linux/platform_device.h> already provides of_device_id, so
> please don't include <linux/mod_devicetable.h>.
> 
>> +#include <linux/regmap.h>
>> [...]
>> +
>> +static const struct of_device_id rockchip_pwm_capture_of_match[] = {
>> +	{ .compatible = "rockchip,rk3576-pwm-capture" },
>> +	{ /* sentinel */ },
> 
> Please drop the trailing , after the list terminator
> 
>> +};
>> +MODULE_DEVICE_TABLE(of, rockchip_pwm_capture_of_match);


Will fix in v7.

Best regards,
Damon


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775903;
	b=M7riney407iSG7pJm9hIRzpKNsQtQg3uiqM0EV8NDGQTx4TvyGBtw0vUzClVqtmeNVDb
	 Z1EKXYfjl2Ud7Sau5VJLsvXwM0p65sCBB9CedN6W6dLCbpLYXMx+NPU3WXJoJAHwLdBPC
	 /EES6zwsKqNLLDeqaSLbVmAVPicVKvb+/19U2ZthzxYuI97R8IvrApmQmOHyPxxLr6YKu
	 pMbVW1QF3+B5l6Ih0iITSCHlwRUnviESzzPlPKe4WG3gpnbO4ohwi7mOqEjQ9TwV4u/az
	 2PicmsTxMkSqPhpWAqEplDtY4qFYuE70k9qu4cqbIUI1V0Vgb+/JtkJS2YZ4H0oODTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775903;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To;
	bh=TcC7Wa97IMBgx38LUwA3+KVSRYuLvYy9/ls/5IyFBPk=;
	b=GsUDhshgBhSAjCmkSv7bz2sveFtJEjQIlVTq1CD4g77v0Yz0Gq6edKplinuTaCfhC3aI
	 aXK5/NQq7vUtii5AypdCN415dZXxJir7GSjwSV/ZTKvenPjf7n4qmYpWq8TpETxxw/rD4
	 eWm44VZn8FF7cec3TiyGxdd6Z91DShFKdQHX42oSu8lc8c74GUZy2II74ZuKVfyjWbvaG
	 PBvRCgUIyYCukzGDAPcH9Im867Vb1lY8XwLXFApVUnIQrgwp1qAElVKoq4tru54GSUM+8
	 JkiwZROLAiOtNJRnq3LwSUbMBHnElTT1Gg1ayFCLJcQlXoRupZTGw3ftC8qGRXTQrrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=YbZir4cx;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Opeab5cy;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B26D606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 14:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B26D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=YbZir4cx;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Opeab5cy
DKIM-Signature: a=rsa-sha256; b=YbZir4cx6FoH4kkFfRKoSdZerlGVsgAcxCtWIz/aKIbQGm3BKB+fV3FjImFX8Vs96NjX4SBg9LJJN0BVMyy8A0V6fu5rDPmkovo0pVex37ngAo/nET71OxpMZ+pJQoxnY/kuFj6CdiAPx4zxEZYJMG6aw2PlRDf1dRPdxhf1BFmPo5UBmOELk/soaNXiH8UiCqASYM7l24E2Qvg0UIvVjjcr8+ZHcOHT089RTpziQ4fqte6/AlA4qOJmS1bAl/GNEBFCERBvnR2t6zU4V8IWz3vUfiWtJkNzpLS3E9KX4wGj0GTTFJXVVKQQands6bifWLdw6lgU4s4BCms9Y5PLkg==; s=purelymail3; d=jakkapong.dev; v=1; bh=M9l5ALLsV6spnab5YDSsW98j6jSLboe9rwZ9Lp20qMw=; h=Received:Date:Message-Id:Subject:From:To;
DKIM-Signature: a=rsa-sha256; b=Opeab5cyn2vg06CYvy8owDfqJ23kgRzAtu6CnlFD9/CgFuc8qbsNcvitRVnfMsu9vMjmgOhpZcPh3gj8w9kZafYvOQUWn5m59fR1X28CKDYXAGh+HWSU90GB9DM1VOAj/tsnEKFji/pqfQv4r+ExS+DyHMLAtA7vKmo7Bn9dsio76YU4kyg58EBsqGa0xiODQ1gPVF2O91LaMG3kEJDXNHe+NT8MZm2bkPYaJrQXMGe2wA5aX3G/TDeVwSfziL3Szjz63Y7XIVBV4LJZbqA8FbSdyo4YhfjTp81i6YnoaQAub5VoNf0ype+XxDqp3QX9tLJt81HFp151uqG7DtwaHQ==; s=purelymail3; d=purelymail.com; v=1; bh=M9l5ALLsV6spnab5YDSsW98j6jSLboe9rwZ9Lp20qMw=; h=Feedback-ID:Received:Date:Message-Id:Subject:From:To;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 892261486;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 20 Dec 2026 14:11:39 +0000 (UTC)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 20 Dec 2026 21:11:34 +0700
Message-Id: <DNPMD8DKA3A0.3POMTN4WY5K5J@jakkapong.dev>
Cc: <linux-iio@vger.kernel.org>, <jorge.marques@analog.com>,
 <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
 <dlechner@baylibre.com>, <andy@kernel.org>, <linux@analog.com>
Subject: Re: [PATCH] iio: adc: ad4062: Reject non-power-of-two oversampling
 ratios
From: "Jakkapong Saksrisuwan" <me@jakkapong.dev>
To: "Jonathan Cameron" <jic23@kernel.org>, "Jakkapong Saksrisuwan"
 <me@jakkapong.dev>
X-Mailer: aerc 0.22.0
References: <20261220093714.23284-1-me@jakkapong.dev>
 <20261220125319.50970478@jic23-hlaptop>
In-Reply-To: <20261220125319.50970478@jic23-hlaptop>

On Sun Dec 20, 2026 at 7:53 PM +07, Jonathan Cameron wrote:
> On Sun, 20 Dec 2026 16:37:14 +0700
> Jakkapong Saksrisuwan <me@jakkapong.dev> wrote:
>
>> AVG_CONFIG register only support the oversampling with the power of 2.
>> Reject values for which is_power_of_2() is false so the driver does
>> not silently program a different averaging ratio.
>>=20
>
> So what happens today if another value is programmed? What happens at the
> edge conditions?
>
As the output is the average of the over-sampled datapoints, the impact
is not really visible as output, likely rounding differences.

curently it takes the floor of log2 and write that "val - 1" as register
value. When the value of 3 is used, we get "ilog2(3) - 1" , which is 0.
From the datasheet 0 equal 2x oversampled.

To summarize. When users asked for non supported oversample values, They
get the highest power of 2 of what they asked.

|   asked                  |   oversampled    |
|    3                     |        2         |
| 5, 6, 7                  |        4         |
| 9, 10, 11, 12, 13, 14, 15|        8         |

I can see that this is more permissive, and the change would break any code
currently asking for non supported values.=20


>> Datasheet: https://www.analog.com/media/en/technical-documentation/data-=
sheets/ad4062.pdf
>>=20
> No blank line here.
>> Fixes: d5284402d28f ("iio: adc: Add support for ad4062")
>
> Unless something actually breaks (rather than giving slightly unexpected =
rounding)
> no fixes tag.
understood

>
> I'd have been keen to have this protection in the original driver
> that we merged but now we have had code out there a while, I'm less than
> certain we want to reject out of range values.  Probably fine to do that
> for this driver as it provides oversampling_avail and so hopefully only
> values that match were ever written.  Even so, needs a commit message
> that talks more specifically about that ABI change.
Will do.
Can you confirm if v2 is warranted based on the potential drawback of
the patch?
I'll look forward to other comments as well.

>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>=20
>> diff --git a/drivers/iio/adc/ad4062.c b/drivers/iio/adc/ad4062.c
>> index 8dadb978d762c..3c69dbe3a6dc4 100644
>> --- a/drivers/iio/adc/ad4062.c
>> +++ b/drivers/iio/adc/ad4062.c
>> @@ -333,7 +333,7 @@ static int ad4062_set_oversampling_ratio(struct ad40=
62_state *st, int val, int v
>>  	const u32 _min =3D 1;
>>  	int ret;
>> =20
>> -	if (!in_range(val, _min, _max) || val2 !=3D 0)
>> +	if (!in_range(val, _min, _max) || val2 !=3D 0 || !is_power_of_2(val))
>>  		return -EINVAL;
>> =20
>>  	/* 1 disables oversampling */



--=20
Best regards,
Jakkapong Saksrisuwan


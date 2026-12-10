Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861656;
	b=yb49f5RVEXbt2K0LmlsR6GcnaGFjf/b8KqHgNZhfMcf2kUnSP2JiYyMS+zUv+1Y6O8DC
	 35UyH74rkuub9FCSBrkcw9hSRgW5/LgKFZxYls6Ykd4n32UCqM7ZYovXmuv61+mzebS+Z
	 IwJqz5UU3W/B4Q+44x9CLjuMVxFEroulJ1CckSboXp9YyU1SC2lenedtJCEzQXfICkpm4
	 y2vxrrYXb3E5uyv8NTMnXpK8h1NbGx/8IpujyeeA3k5Qkp3VJ3sJLS92AmpnOU3U7cMzJ
	 C/naDyEtI2cgbe2xRXO50W4ubbqBMmnckb0YtoCUyClLjg9DjWSZThcAhRAf+GBV0cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861656;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:To:Cc:In-Reply-To:Subject:X-Mailer:
	 References;
	bh=Q/WoPEZxBi5KfPHPElUSh1li2aYgQa3kDPDnI1RgLmc=;
	b=nrOWGZKrn9p1ccfGQfB6+vOaxdDJYAHAvig2mZ0sA/YL5JeOk7I+17mOUdTIhNEjUlpQ
	 atTrVUxV3UlqkIGyYoVHehF3v5lC9/oJDONFncwReFzCKxMlvo5UtU/z057/AQfqBc22T
	 QHTHQcH9Pf4OmJC2jqNia99xXSBvuAf/4gDhuiYXYwE4yD+MDlgBPG3UJETOfa8EidZUd
	 acbyGYFtTurNNJjZ2bb7/P9gvt+3QncLloEgeYXKON+nhC24bfQbEheXyCKhOfOeiuS/2
	 tdsXqZ8VU5W5gjoIvxz9QStnqyyA5fm+7JxZDf6VO+dAfUYNcCIR6zGXif5l6JZcWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maxwelld.cc;
	spf=pass smtp.mailfrom=maxwelld.cc;
	dkim=pass header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail1 header.b=QoVzM8L4;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=Z0Ftg+Ed;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE454606A329
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 00:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE454606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maxwelld.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maxwelld.cc header.i=@maxwelld.cc header.a=rsa-sha256 header.s=purelymail1 header.b=QoVzM8L4;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=Z0Ftg+Ed
DKIM-Signature: a=rsa-sha256; b=QoVzM8L4F3XlwOcdZV6KQMafMmEEQO1SWJH+g5Ld5Vx3kxFcNKzyHrtrb2acy9C2EpBZF1UARlsrezAgM86k58os5IAlm8oh/t+f0CWv2wAo4wCj1v/DrhNx4wgPUu5/JlW0zej6/ebWTDKhDoMag++YPxdmfurIGbTOTugbNUwPEP+71jTnQBdu9H/t7emDmj62niRVjl90m2YaJQd9/jQ8BlMxYTfpMGpPTCpLRZ/GxsvzdwM1b+m+Z9N3BfoSSn2Q5dmfOoNlz00V2mN/oaC5MfN55Cs8slQmyUMk2jtTIeSgkLABXkjBIT7edQlnGKhVKidURtiJusBjf6V3PQ==; s=purelymail1; d=maxwelld.cc; v=1; bh=yZyHlTnGhIbXjoFKwq/djvRAxtbEd649PdE7AimC6RY=; h=Received:Date:Message-Id:From:To:Subject;
DKIM-Signature: a=rsa-sha256; b=Z0Ftg+EdnY+YKhWaTGegSjE2ubPPPlqj8/DPx/bigCiwA9W7H4RK5eogbl6/oyZKR50qU8WCwV2b5+EDpXtLjlJNNMD2THMKjfaMXG1onhxSPSmOFnuKWossPZXYxlJU61KVOkY2rDMmQwX5Qud6+aPUkkw3tcXbm1JDX6R7BYHiGRIx8NsWYiYYYFA5KfoRTHqL+O0WyVr/LZM9xzQzvztsI6wn9ICnHSSkdZgMnxZqo+KpFTycuF3IeNBNSbB68YE0YZeIsrkLcMojyiyvNJgqrPWRqf9RYMLuaQ8Ke6vfDmdQA7TdkHV+zGZ2VYasvHmYy/Q2W1ymWn00dXt7dw==; s=purelymail1; d=purelymail.com; v=1; bh=yZyHlTnGhIbXjoFKwq/djvRAxtbEd649PdE7AimC6RY=; h=Feedback-ID:Received:Date:Message-Id:From:To:Subject;
Feedback-ID: 1013395:40550:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 307600743;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 00:14:04 +0000 (UTC)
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
Date: Wed, 09 Dec 2026 18:14:04 -0600
Message-Id: <DNGMAJOD7CVU.36BJ3FVKXX7E4@maxwelld.cc>
From: "Maxwell Doose" <maxwell@maxwelld.cc>
To: "Andy Shevchenko" <andriy.shevchenko@intel.com>,
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: "Jonathan Cameron" <jic23@kernel.org>, "David Lechner"
 <dlechner@baylibre.com>, =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 "Andy Shevchenko" <andy@kernel.org>, <linux-iio@vger.kernel.org>
In-Reply-To: <axkx_zUaJzRCv6E9@ashevche-desk.local>
Subject: Re: [PATCH 3/3] iio: potentiometer: max5481: Use
 devm_add_action_or_reset() and drop unused header
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
 <20261209-max5481-cleanups-v1-3-c9a76d882c65@gmail.com>
 <axkx_zUaJzRCv6E9@ashevche-desk.local>

On Wed Dec 9, 2026 at 4:48 AM CST
Andy Shevchenko <andriy.shevchenko@intel.com> wrote:

> On Wed, Dec 09, 2026 at 03:45:30AM +0000, Oscar Alejandro S=C3=A1nchez Lu=
cero wrote:
>> Use devm_add_action_or_reset() so max5481_wiper_save() is properly
>> invoked if registering the cleanup action fails, and drop the unused
>> <linux/iio/sysfs.h> include.
>
> This should be two different patches.
>
> And for the headers it should be two patches on its own:
> - sorting headers alphabetically and grouping iio (and others if required=
)
>   as Siratul mentioned)
>
> - following IWYU principle (which include the change you proposed here)

Also, I took a look at the datasheet for this one. Says that on device
power-up the data stored in the NV register is loaded into the wiper
register. Thus it's probably safe to assume that we won't need to
rewrite the NV register on fail (unless there's some quirk with this
device). That also makes me wonder if the command at line 160 is needed
(as that loads the wiper register with the data from NV).

Thanks,
Max

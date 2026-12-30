Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608114;
	b=XTcDkJswouPUsHqYsWKsrpmtq4opynj6adRTu/QtUIwOnPVqMb4fXAtxZ1i7Pll2jkHF
	 Vs9kGp4sgYjna3JYmw/0Tg/lp7l4iLhP8oVyeWjJKdD9ax32L/SQJ7e/v8GZvqc8aNcmd
	 /z8/1DRfWuk73JsIWVW92mHIyrcvIWqSyz/H/Jqg9N/So3cTR6DbcyelNhXskhmP1l3G4
	 /b6FFFMwwBcZjfXViLAvOJuIh2/6jKsNbO+Sb9CspXFa+FOPX9IK+1Jn+Ns4EB1PrvqQk
	 qme+xIw1xLD2kqbbJ0/HkU73tMHr/DXR29pPKXqjIJMh5ZwFPeOiFazRbacZAvdWdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2B2VqbsRJVBS1JhTgD0YURHlAsuDRVEnybkVAQ5rCNU=;
	b=piSuFZ7nozPwa678fJ66qMocdNgziuzKnUo01F3qlsY01weiuls30Nju3vIa4Q2W8VMl
	 8qSb+wgcRfYYjlGFjeZg9iniORGL0ls13jr9VFuTDJVOXuyhJiu1riscWRkbDe4WFXv6G
	 vXPViUeftlFueVDnF4ees3wrRCIjrGmkpL0YeQ6Z/wwudI//tjcKQObF+vy97ASX3Zguz
	 oSo5pkIk5oq2uwjhP3tdYM4rxz63wBbvLMNBat0dvaJ6Lsa2MfvzUShxMzrP/5tOZHB5L
	 x8eSt9Mj7FME03Z6kkPp9fzlGdBx/IQOcQdGWhdRPak9Ilak83VxiE3qyT0fnWVvBnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8pXNiH0;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1C4606A335
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 05:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1C4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8pXNiH0
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866709790c8so3867142a34.0
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 21:21:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608112; x=1799212912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2B2VqbsRJVBS1JhTgD0YURHlAsuDRVEnybkVAQ5rCNU=;
        b=c8pXNiH0puC6ioqsJTh43qFslKIC4QL8H6ID47MQiiaqhYibmXDLnF91ajsFmK05lF
         r9i4mp5nFVVbE8V5VDEjMNlYTjnr+zroOKeSpCndGWd3esOS3R0ptII3G1lkX+ypMN1v
         NOhumx1+WExP3cgRwIGnabqqM5zUlnuCleeqna9Fg5+QV+B4HougT+NW5nXWzW88F7Or
         Vdf+M5FbAF4BXb0WoE61FP2F+5TgyZll1czDvPuQGJvd+2oGBbIw06jN0rt4uYBJTGtT
         kvw30dUyMh2DDOMo+7e5/O4Ej+QfAP37IkXTFTv8brlOK21OKuMKgotmVCZZWzp0A/rl
         cfxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608112; x=1799212912;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2B2VqbsRJVBS1JhTgD0YURHlAsuDRVEnybkVAQ5rCNU=;
        b=JzMEJxu5i4osu1UFPeIXuG4YxNw7m+GBjnrbaVWrLc+ViIlouAL453a0CqsyuGDOZh
         ck/p1/9YQ7bj3QXXRz8wuLKFfW1Tx6bBJnoVe+MsdMOJfvA8GL6xR8oM0ppmgwFi+lX5
         BenDv7z+jViXGlm+CVYuGHn9Hx3gyLBolDWvz/q68VRNHze5USVkULGSuV+fKSKQHPRp
         IsaF9Q/EDtNRSFWty+0Dahj0ef5RSb8Q947wpdokrXeNPeFSXhYS8l2zRl5Zy7dvOdG0
         KE6IxMOZnBpCcXBITiQv0le5aMo+BGTxrOmRpZ642YfThC67tafmE0/G8RqWxwQ7s8hr
         ve5w==
X-Forwarded-Encrypted: i=1; AL+hErFFhuAPP4KwBThRwDnhhymG1adNo0mOeHOuELwUU4o2f/Y3rNVCY+Tb6lb17PeeAGEYM2xjet22J5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7m1pFMh8P4W3t55g6xnKBBsWXzAvfiyx8d1zYYgQ7bt1X5l2T
	OjkjZm664AUuMKKhj4h1D29Pm01c6hnaVPWRuvMz2QqZs3sx7SP4O+UAhfx3tA==
X-Gm-Gg: AZFdTZeh5H1258TFbLbXUUUsSPjrxK+oTfDjjl57jG2jIHgof+RCjEo8Uiko4RJ90cL
	cuJVkfMr2CHFNNR584cfBeXZF1dgD1jSWqKJGDZK7HzCb5ss6gf2RZAZ25GzNUDQ7+kvFQ+0H4O
	i8BLK4s/MHGWbVHj+xNF7IPSu9W6J6YL0C5L1SPJApkEpZK/o/rS1HlGVY8O90e0kUYKQltvPo+
	SgaLvLjV37HPr/k3F9szHp627PS+VCg6TrjocZc/Mtr8U5KYZPKpkJ2VK8KNmHxjvuHsOHfGOv1
	jxXzGqAhsp55i76IF+NLttnLqLgsI5W0MQiTeQTSYGz1Eycd45/a5bo/khShmeECdCmMEgZRrUE
	hFNnaGxwr7cu0hK3bkEDbWfy9yUf1+8WiTfWAs07M4UX0kyJz60l53IyZOko1E5n+7NFxUu6RVM
	wfDjR2+1LK8dxDPQd3YZ0SUCryCDgPKX2SnTPVinn7jlOMShDa86loejFNzQS3UN7J5FVgN/Mxn
	JSStw9svpsHtz8KXb+8fOH/ZQs50s4hjPl9MOjWKgCISMUsdzbKHqnYq8CE/WiZtmOP0EKgRhkt
	G/4oAvVjtEQBgyx7+yV2F9zZbfukkQTGGH/lVvWvI6Ko2JK48IR1JkGSqJWoYgo2bh1utJ0f8z9
	NsGpL8NLtvUYFP6LosAI+8R2EET0LsHjNwLdgWysMhw4D/JnbL+9LqRvAEp0f59YftEsvDRzepd
	MqPTl2bS3bpL637MA7ZNWUFiLmMdC7MXPbRmA=
X-Received: by 2002:a05:6830:2e07:b0:868:6891:4e6c with SMTP id 46e09a7af769-868689150f0mr8442597a34.27.1798608112588;
        Tue, 29 Dec 2026 21:21:52 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm32576098a34.17.2026.12.29.21.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:21:51 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Crt Mori <cmo@melexis.com>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/2] iio: Disable runtime PM when registering the device fails
Date: Wed, 30 Dec 2026 05:21:40 +0000
Message-ID: <20261230052143.663096-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

pa12203001 and mlx90614 enable runtime PM before iio_device_register() and
leave it enabled when that fails. These two patches undo it the way the
remove() functions do.

The patches do not depend on each other.

An LLM helped write and run the reproduction tests.

Tested on next-20261221 with KASAN, on the QEMU arm "virt" machine with
test-only fake I2C devices and a kprobe that makes registering the IIO
device fail. Before, runtime PM stays enabled; the next bind of pa12203001
fails with -EAGAIN and the next bind of mlx90614 prints "Unbalanced
pm_runtime_enable!". After, both bind without a warning.

Yuho Choi (2):
  iio: light: pa12203001: Disable runtime PM on registration failure
  iio: temperature: mlx90614: Disable runtime PM on registration failure

 drivers/iio/light/pa12203001.c     |  5 ++++-
 drivers/iio/temperature/mlx90614.c | 10 +++++++++-
 2 files changed, 13 insertions(+), 2 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076520;
	b=NOCJLaPFJRaUvwrD2vD0qo/sgysnrhydhZH+D+sqN4ZAbjrmVJQxk4t8yU+nx9ctY3kY
	 +MzdmE9VQjut+8W631qipXhNK1FayNgA1rhXeQNjTfzY2DscNwkTD6ujA7tkZZWjVvtZ9
	 D0b14lQ4HzsFC0pigTlh5eLm/bjkW/RehwM6kJxeOmvXLg+6h+uXjS5gPBvQvpuWjLE/d
	 ASB2hmp4cf2Oz20MjHQiXXVS4GZJSNbCZT4ERcvuZl313HfK9l211dIbTsiu3/GYbJ1ua
	 Sllay9vkiYcFo8MANJJrIYMgrxs3EW1rH64Oq0RUymyQ4kwtdpIC85r588+jl0Ftpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Su0OQ3iDvcrGvokgZBxKf0t/0NIdkxUYTtfoHD3/M9Q=;
	b=uI9AIaZ0foL5zJ4zrdVh9MiILRNKJ+2HuT7M0MZ8VnYLbKyCupiBdsZkaBXCuhsi0gLr
	 loPrkHtSYgRqeLK+AVOWZ0wcQLv6WU7TN/LZcznK5ePbuOvYYHrnbTEYXB8/eJ+7ntGJM
	 wddfwJhsibFG1lDhT7CzmTsBPasV02DFXUkGkOU18JIRKv+LLrW7AgPN8DRIqjo7X44+W
	 bubdndTdNCI9n2Iv+QvTLr9fwokQ5dCAwiMVAvtYutjyXPpJpBXQLO0w6/6JY2XvBlrR5
	 i3faD3C9Sjgo660vuXTz5eYOrwinDA8TfcbIWngr02kC42nTILIH5pg0kbWqaS/Yrdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3BEYson;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 190B5606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 11:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 190B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3BEYson
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so2344395e87.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 03:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076518; x=1797681318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Su0OQ3iDvcrGvokgZBxKf0t/0NIdkxUYTtfoHD3/M9Q=;
        b=Q3BEYsonWTEPEbFAng7wJ3sTWqOki8+UNJo2Fk68LwAhzakro23FPMGKtMJ0q9OiZZ
         MPWiVnq2SHf3Ox98CQZEgAgBeEYa3GTrozbelAvSAZpdsoxaebjcU8ZwZvhkHS62t+y+
         RP6CUU55DGSh1eispFI2C50nJE/cDq1Egev6bFq2m9x3ZUFugfktnJ4WZZILFmFjd2YN
         adnJInvb9tymPi9RJ5noUGDe866K8lifMo74jaLu+eXV2/MSYgAOR2uO+yqgGzm8B6Fx
         crtRjHyzvBxpeJoWIs9dWvXBsIutBy7NWRWFHzd9s8kIGSLovkiY1nv6SpPb68esYoCQ
         Oh2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076518; x=1797681318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Su0OQ3iDvcrGvokgZBxKf0t/0NIdkxUYTtfoHD3/M9Q=;
        b=DjO9sckSbLS1BFhdzRN2cxtj+Nuri4ZfjsJ7M9HGa/g/0ELpgij9AFo4sla8jEkD/u
         oSKh+LByhTaf6A67ObJjACzMBCN/i91nyhMVhbuSB5NTJjNfe0JndTCN2p1Oz/uMLQ8o
         JFYV0beZrmeUrtMp+xDZFiOQHDMpkT2GdPl+JYd40jor/I/MCod0dpmleaIsKnKWwQNE
         IGFvHVq5+nf8Q9q51xMhkSRJqR5cwIPbJqMiilUFgu5I/8tkemRc0GDalre/5Xe6xeMT
         NUohjM54f7IR6h0NWt4jHrAan/2+rnNIgoqbEy7mrGgcohQmWfL0i7G8YA+ocZuk/FuT
         ZNuQ==
X-Forwarded-Encrypted: i=1; AL+hErEH5dxDUETbZILSc4oY+S65wjidunHG4dxk8puyw415e22A2SnzEhd8yz9cDbfjxWHkiM5+Io1xtXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPMW41NdoQpvhmVqYX7LYYianzPNI0H2BHlga04IVq/fZh2Uqf
	qX+fwplMMomZRmBXIZ3827ZpZItnMyTw89La+EjhTzg8OhF/KCww70Z2
X-Gm-Gg: AZFdTZc90bFWlz6JDx0Ge7hxHAOxeVsDvl3aCZztNivJbwCf1AOgYDqQa8qaRwlywsn
	hEKYr0tFnKEcR5eJOj+LLGsguPU+hfOlKYI43oWVcD1xGWHtpDEliJALtDKerV7RMmcae9ypi3I
	bU/5S2R/A6lBIYcUuepgY9D1krP6PLE3uSP88/UHN9TsIbRRuF/SnSRV8RJnT/Netz2WKhow1ZY
	p4R72JSXgDodDfY9AKV7BHAVlVMI5FCp8qnzosJ7fCv7HKz7fviRBb+Ke9l89T4Wsp9LDuWtTnM
	0VWy2NER8y+DsUHyWpmgm89rt2cND//4G6RaMUKwTPnRi3B+Pl5wpEt3sYisfHrFFi9uLJWGHPN
	etMiaHJENm0ud0ZyWlIIZNFHrXkh8m86kzojhi+jmk7qRWziJT/c1YNA0PgZpIHEXhXM8sCKrBF
	OZ/724YEyZdbfCOe/+wJsTaWYjI3ihS44odmwlVZ98HSARf9vhggH8RIwxFkPTkreNV5erXxUJO
	FuzTfv2+RDNNDb/9n8A9d60wKDwuopHy8h7a7birSMHeY+9WhpfZopL2HeQChaZfGH5klYg/Nq6
	YyA763xUGJ/GG7hqaRS++pE8o+cPwiOvbQmdloCiUT35HQqrMer6zfszS+0p5DCKbiYRgCpF8Tg
	wA51RDWpM8RZtZ+CDL7aMmmagThU8mv8xcspgCqY=
X-Received: by 2002:a05:6512:3411:b0:5c1:ae60:9b12 with SMTP id 2adb3069b0e04-5c518980588mr199425e87.60.1797076518145;
        Sat, 12 Dec 2026 03:55:18 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afabb1esm54801e87.41.2026.12.12.03.55.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:55:17 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: andriy.shevchenko@intel.com
Cc: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 1/8] iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
Date: Sat, 12 Dec 2026 13:55:14 +0200
Message-ID: <20261212115514.163679-1-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ax0n1YxSozFGoDs1@ashevche-desk.local>
References: <20261212095408.134360-1-zoone.rupert@gmail.com> <20261212095408.134360-2-zoone.rupert@gmail.com> <ax0n1YxSozFGoDs1@ashevche-desk.local>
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

On Sat, Dec 12, 2026 at 12:54:13PM +0200, Andy Shevchenko wrote:
> On Sat, Dec 12, 2026 at 11:54:01AM +0200, Rupesh Majhi wrote:
> > + * Returns: The debugfs directory of the device, NULL if it has none, or an
> > + * error pointer if debugfs is not available.
>
> Hmm... The last one you mean when CONFIG_DEBUG_FS=y and for some reason debugfs
> is unavailable? Is it even possible situation?

Yes, with debugfs=off. debugfs_create_dir() then returns ERR_PTR(-EPERM)
for the "iio" directory, iio_device_register_debugfs() only checks that
for NULL, and the device directory ends up with the same error pointer.

I'll reword it to "or an error pointer if it could not be created" in v6.

Rupesh

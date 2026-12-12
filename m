Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069258;
	b=XDIPzfDvf2bWMkD+pQ4CMrUEcR8ESVhxwR/7S7j8VEhyrJkm2L8+FpSsTJZmWhnGW0Ji
	 ok834hoheryCeGiWwQV6sm4x6sOg8gkCKxF07K3HTIB21OUZiRVA8TmrwD6vYEdMkqQED
	 mpxeRQEu37sTKeAfcxXhICt5DO8zjgTvCQ5xvyDaXDPMqDkbZgyMI8oPiwqgUP64U88j8
	 EJxvfOY1h8TqfiqebzPAg3hr1CPoMmDqxOzDOgpYGhW1UvSJg2LurH2cq4FPgaAsGZ38K
	 KzZ+E+HsKM0k9mewq05n24HI5IfKIQwYzIYsFpc4hDy2Rs/4dW/pHvDuRA0XO5HANWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
	b=IhC2LiEqk6QIKEVsiIkZIcARHlPKVC7yLwW8SuEZqRlMsEyYl+QyohiDY6tsz+3sYahB
	 sQs0AskS658LsjtyOCeiv5RFoL9Z8eCPXmaAM3HWFhZt9/Tob4WUZxAcLb2z5JWg1mjrW
	 OWtZIKbwD1RWvTWLtozpDHQfFeOsTAvDZ9wTNP8nNbAgamhFbcTHd9WuUnficwFXhFWFT
	 Gswj0pIkXwNCBsdd7Li8Fe34daBsYfF/ut/EUQK3VbLMdoNbeK7KRMvOCi9tAUtJ5Tzqh
	 mfUXUzfHMZV6XOAkLk7G56G84FCptx/Ol5kF7xhYEUW2cZfMboDx8yBq0jyr3WN4kvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTeTRY15;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DE7606A330
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 09:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DE7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTeTRY15
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b0081e51c5so17642621fa.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 01:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069256; x=1797674056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=JTeTRY15ZtFzhSCDkfKyiq7sme1IQeVuGZCPfyCwIAgTBSEAQ/TSjCSsJy1JVhHi42
         pNb/n1T0uN7uiaDoC92DaIQfhc1083LrtvJ89KKyknudKH6BulRhMBr0Dtr1tgcxhOkc
         jmRkMPANEAdgR0V+7zlC8ZLe46+4521xI6cLxoBxIbt7ZW2nRqai09xPSYVnOhbDR20z
         iCKdRrUY/NO6ixJ1bjU2hH0IcFo0aCU8wtoWXvSDcvxQmY262K550GIMJPR4XJ3joOUZ
         r0JjY4e6RTSu/88Wbq7DogPXxzz/SRjgNyz2U2IIdEYlJl4P3ULnGzXbSflN6lPAZiPz
         irbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069256; x=1797674056;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=MUMxcNwSZcAx2ChR1l9zHk6DoeVIzjsRZzupRrylkg/nN8APsqr9B2uJ6fQnF780Sj
         M5ovhj7fjTKgkNbjslKiCRlUYsCPTZO+MQbpZZGCRpwSphqSQCRBqZ29hvvsunNb3FLe
         aUslYWEIlZL5sdYT13xnjTVRNkUSnLoBAyjfw7rVrzvwwUtj5xSOW5E/D1COQWyuH1sq
         BGMHt1u5YO6mBDjx61/Y/fP6TsoRML3PYvkKog+qYRJ9bK+muTXFPZVsWANYxU9ET0Oe
         00SP8IZ3bbe+YdaNWmz6wygAWOs43NjH8Sj9wfcpGsFVEwvPQ3jyEdzcPC2oKTiFPuml
         NKNg==
X-Forwarded-Encrypted: i=1; AL+hErH2yRyjUkZ7MmnP9CbX60NjYzSSme2UwKm+cwzFDDj9O0aQLEPtx4cViWe4DNgusPrnL90cyyg8xB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnCZw+EaylnBsS/QYKkluCROF5WxXQLA3GxoEuoU+M2FKwvbd7
	ZGlAY2khuqX0Lz2VU52yrZmjjgkHyZ/R/DD7bVwFQ8hHXzfLEDQLkda6
X-Gm-Gg: AZFdTZcRy9PBXAX2kuMrqrVizYVrz+x2LwVrkQYLwAXmjo4n8qELK7J8lzZ5W74PNor
	i3lMnFv3ve6Fxb/Yv6X3OWrSgrxjsFL6afRAipg2lLMkQWhVOhxlhg3k0Z3g/NBRaiQxwYt53Zq
	8rv8AZiZL+G3Z8pqM//8//FqwKZQFx0qakWOXBC4ZGcldYMrSp99paHlFryRSzXqY/d0ASolA91
	DO0L++0aBWvFgk8eXcKpGYHcV00g97DDhdCvr7z1etoU7qhgBc7RmKsj4xdRRHB3BM8Y7D5AVo7
	ao9VRyfD0bpSyi0e8jjjK3S/CRdZO58/WX5Nyp1BR0FzT3+nIjy5rsYE64OhmK6PaCO2MEnEWHF
	MN/7IpknuxXkGvDMT3YHEXQAmWvxbuI6cXcPtg2UQWx163+SNteaZe2B/24qkZaZmzH1+Y1QxSW
	kdGxOaSC/aEMP5f423qGXYJsaSxJZ0FD95yHRukjBRAFw1DxKdhl0/mTJrZuQn/hzj1BKrTPbbD
	5cUj2Oikp1Z3CPBTBSKDpqhoVpGNY2cnqtQ3uJF4DtdsgBurwXmhGRusL806gwnp/NLOP20x4wM
	3zXdTMopOMMaeecGJzPFpW8OJPTmwa5sp4wKOUeg4lqNgFdFIMpsnOsekXdrdgOsDE2RKss5FzC
	Tq1j47djaD4QZKGYHHqXoS8BdmqdudNpfvSN5tAX4
X-Received: by 2002:a05:6512:3988:b0:5c1:4ef7:d9d with SMTP id 2adb3069b0e04-5c51897dafbmr107488e87.53.1797069256030;
        Sat, 12 Dec 2026 01:54:16 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:15 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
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
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5 5/8] iio: accel: bma220: use iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:05 +0200
Message-ID: <20261212095408.134360-6-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212095408.134360-1-zoone.rupert@gmail.com>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Tested-by: Petre Rodan <petre.rodan@subdimension.ro>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/bma220_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c..4c595177688a 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -369,21 +369,11 @@ static int bma220_read_avail(struct iio_dev *indio_dev,
 	}
 }
 
-static int bma220_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			     unsigned int writeval, unsigned int *readval)
-{
-	struct bma220_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info bma220_info = {
 	.read_raw		= bma220_read_raw,
 	.write_raw		= bma220_write_raw,
 	.read_avail		= bma220_read_avail,
-	.debugfs_reg_access	= &bma220_reg_access,
+	.debugfs_reg_access	= iio_access_debugfs_regmap_reg,
 };
 
 static int bma220_reset(struct bma220_data *data, bool up)
-- 
2.43.0


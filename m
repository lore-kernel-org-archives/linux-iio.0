Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041740;
	b=tfV6qR0ZXp/5oPqe8a5Ehwx9paMsoal2zCxFDL2B6UFIpmdRg8wpXjGIt93/ZQE8wO+J
	 iNuKCP+tPx359ycTMwfb7hs8AWK0jFFyNn/qPPsfHvnoxdRCLk6wmguiVAn6Th5olYGeI
	 tsPaO6doyMjJ/ppOs8B+jR9uJiSOsUUl5MJDz75LusFq81YuOoKKo3JOwHhW2q5aSJaAs
	 yIlqHvFHQeYn3KXMk1Y13EKIWa+SUZ5mpwmezfQULKi5RDGqI9lybbEJ5XQGaqOlAs8a/
	 x9SWLMiPi8K7iI4CfOJFzeG8PFYo6Dxaw54i7qtYipO3MLCepJYv7EzkSc3C0kbKqWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+3QxLnmkmiSLH8C6Y2oQsaMpIgrbe1wTxKqA8j09YUE=;
	b=NPrGcnZL17DHrFCtLCsT+sJSh8NpQx4ib1T7wtD25T9FVnulsgf90OA9lcqnspAxAt/y
	 7NkWMuZ5MPjh6YJq+fWdVKbRMaST48IWXR24tKscZKerxmbP9OaQyweGubKE2YJX9NgmS
	 0iwRTY2UOMem1pK6FrxvEOKFZeCtsSUOZu/41iU6slCPj+X8UxU0eeO3pcheGhmvKQ+OS
	 qFEV5BYdbTCWz7ls+6PMLMno2AbmfRxACTzocYNivlj/EiYzv63fIGBPyv2whIHB4SdKB
	 r7A1mA2+RV5QCTFe2GvlYGCZZszshDvWJmP2DzR+MAMYqjMtiqfAuOEp6MZmKEou6MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSHHoE5y;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3F3606A320
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 12:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B3F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSHHoE5y
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c4d2e2ccso9461899eec.0
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 04:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796041739; x=1796646539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3QxLnmkmiSLH8C6Y2oQsaMpIgrbe1wTxKqA8j09YUE=;
        b=fSHHoE5yGaZdy/fATbAcS8Eo7/jGH20H12A3b4W/+i57cwhzt8uIyeEQKXibGlzqow
         GOftdnisi72CGmnOI+Yd4+kktSko/5W3fUsMbfhtZ3lidESac+DIpprywBkNsulJVZgg
         5UhYjM/YVIemv8LGyBYFIi1Eu6Y8glu7PgFQ4C2+dRV8MSiaxMoCmo2K1iJBLMCmiDCc
         kCnU52c2BUHI2jZ4Nc+9SYOfu113//O01Sn/d2vuFY3J5/svH9UFxbOyC5UzZ0oo9OvV
         H/0j/xJ9y5LGyQsJIY3mp/EmBFS1T82Qdj1b0M1Sxgzh0K5WeiHn3ImkSIDHYRQGbp9Z
         G/ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041739; x=1796646539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3QxLnmkmiSLH8C6Y2oQsaMpIgrbe1wTxKqA8j09YUE=;
        b=IoGoy+5RhvUfvLTtJ/Z59i5km4dxlSbL41/mvRcDJb5MK1zAOnktCY8f4IQBYm8bug
         VxwSdt8Muut/dltn6cb6R5y0SvVGKbaUh29nTlSXuraKfDalLAr7Rm2GWrhp3IleQgOT
         WepntLTKEvXc8ImrntSmDBFn5S9vQ1VHNHu6hxdxBKgqmduyyNTduCiJ8JDq24w7qaWS
         fjssPrj1AgWemTn6IJA5hAkOtJju7RvsIPHOx94q8xPWB0IVPxYQEf/x6HZkB3UILzBe
         qdi/d1RcWpAhtySdzO4UlTQ3afHRyBne88jOp8jhHsepMCu4XRrcEqiXqDWSrAMhryHM
         TMIQ==
X-Forwarded-Encrypted: i=1; AL+hErE+9IF5KJ6uBctZVJvQJSRyW0tZ+vtYbJuQWqAXfH96wt0jlcIdhl1yN6T8dcCFyiYseCyvKqfKOHM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Sk/MVKXxujKj4z22ARl+e8bUEGAi/nQc2RhBj5tmvDPhj5C4H
	H8qQNbnVL5Qp8vJZy6uYpg+ulPgTafOZgwic5lN2CqazsBLShMI4y8OnXlHXPg==
X-Gm-Gg: AZFdTZePHM8TAiVUqgG7iI2j8a1mERk9M3Fv33LwEXSKGnRjDGRPnDysPBsy0cOeoWR
	aSNrpXbhT8IRqjY/4+w/DbqZaIW4al0VvCtbGhhghG048I8bCc/dRrk3Jiyluj5V8qVOlUhBb0A
	lNoMnosCLQ7mt/a3N7Xj2QELLxVsf95yNORz6t5OQxFQiDef7/Mj3c4DeIhJaea4n/uFZAV9gEV
	sibHPPOe2IceKLP3tUQi40jD9qBcRFaLvAZLt5VYuHSUiGBzyr6kMiXeCKR5OB7f6YvA4GrLMzM
	UqRN5MDjPluOwsC4P9mii+l4ci7cwfbLn+FSqOXZPTTRAmDSdJjT5e03OdYUWCok7/1F91psaLa
	Hb25GlneYuiJ6cotxqPTGXne43BCdQGUntOviqE5U66kJ7IPUS22usazZYScDhsa71mvySZr4iW
	hYxmAbOrZgTciXhb7FOEIN40Ht5liTyKZbtoODYesGPy7Xxw4109kbedQkl3zY2IWvZPvkAj5oZ
	9o0/U/m+ST9ZXg1iX07kJxk48ssgOScVG7IZajgWl23PUtDtQZPxDaFQw9YTM8EiQ/vF83QW8jV
	p8eg+wGikzWYq6bRE5NIuKTtouvtE3qAkcqWhN/hKWqsE5sWI777CQ==
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr32133487eec.9.1796041739091;
        Mon, 30 Nov 2026 04:28:59 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm24259053eec.12.2026.11.30.04.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:28:58 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	linux@analog.com,
	Sean Nyekjaer <sean@geanix.com>
Subject: [PATCH 0/4] iio: check more register fields used as table indices
Date: Mon, 30 Nov 2026 20:28:49 +0800
Message-Id: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

As mentioned in the cover letter of the first series [1], a few other
IIO drivers have the same pattern. This series adds the same kind of
check to three of them.

Patch 2 only changes the return type of two fxls8962af helpers to int.
Patch 3 then adds the check to one of them.

[1] https://lore.kernel.org/linux-iio/20261123135554.2983499-1-maoyixie.tju@gmail.com/

Maoyi Xie (4):
  iio: accel: adxl380: check the HPF corner code in adxl380_get_hpf()
  iio: accel: fxls8962af: return int from two read helpers
  iio: accel: fxls8962af: check WAKE_ODR in fxls8962af_read_samp_freq()
  iio: light: rpr0521: check the gain index in rpr0521_get_gain()

 drivers/iio/accel/adxl380.c         | 2 ++
 drivers/iio/accel/fxls8962af-core.c | 9 +++++----
 drivers/iio/light/rpr0521.c         | 3 +++
 3 files changed, 10 insertions(+), 4 deletions(-)


base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.34.1


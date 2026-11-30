Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041750;
	b=qJ94kS9e4ITJ1yWh+RiPG199klh6mkrCrvAeB+aTlCRXjUU4bdHf7qQoWlTBxXLEAaFs
	 cpyMyVxlJBuTGlgipyZiPO0CsDcKGcDcASo2YjNb1CJoCFw5foeGwAA4i2ntY/2AYN5os
	 JioGXb8U7EfBCS/aCwRuOEwoSbBNwIrDbRoSBelUbqOK+riT1nwFFAE7ohl1LSiRBl0nZ
	 si6AvJ2fCLB5YS+6S+jHEq1tyqb4a/Jf3OU3VcY5vuozkRI2Ei3L9X23y07gBi2d7BZ3j
	 iu1+u5GMU94x47xkZbZVfThoR1cytHqIxj6adbPt4ExsQmJQcpMex0N5N5Jh7nnyWpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bnOUKt2bL9GwmYhJ9Y2ZR0e/uK7WKFPcuVO0lkuZeB0=;
	b=ZAafbWZlAAQ2oU6gGMRfEgKN3wlkeDkibP/1WS7IA9Yn4SMUWG7Qh6HwgIBFUXkDgEXJ
	 OKOchXtLTAstcbcA7fU/0heWSUXj0nXFICkFzuevia+PF5XoJaeHOqMi0HYY23STaAcpb
	 enOQ8ZVp+dTiadNvgSPB4GNKGrT1cE4XfS/xH9dcanxDWy7IcK2i+z7RNz6qq5CrhRiaV
	 KzOuLeMFRgOekhcHNTcZmBS8U5XjYbwRhOestvEflUtAV3pqSfs4jbfyCLIpqZ5nFMlU9
	 CWbcNhChFa5w264NY/7z7EdClFacamli8cY9UvdtJLj/BeVBpLx2gjxhT/87yOIZrXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtSrUBDD;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535EB606A32A
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 12:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535EB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OtSrUBDD
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386cf1041cdso9287670eec.0
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 04:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796041749; x=1796646549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bnOUKt2bL9GwmYhJ9Y2ZR0e/uK7WKFPcuVO0lkuZeB0=;
        b=OtSrUBDDSeObYoQHIy9bvmSpUtBBq9FTpjGT9sTE+9T8MOh52pVfEBBlHHMZyH9H8k
         m2MAAxo9GISx4lUwVKF3E4MmSQZdOKatwmhgYbVP0b5JaDtiGAPNlgZzT05+8Lc1l5iz
         eJHz73U9YfU7Xl8qdCgnMd8DtuzfvwsD88inJt05eovjWebItRvdtqKWiOuMcoRJOqOI
         g9JbzZ/kapypKLG/ehjSZO/zfkJzRS0At6ANbol9e3JaMh2kDJ5WA2Th8n5Z8ahJBmr/
         PlzxD4ym1DoydPivFxy1GqY+VMefCEJleou48H07DDOym1cS27+cnDZYcIWv6TLVBN40
         gMQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041749; x=1796646549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bnOUKt2bL9GwmYhJ9Y2ZR0e/uK7WKFPcuVO0lkuZeB0=;
        b=ctvgA/0F3k7xbE2PtUyDCd+euBtwvqhLIY1eM11C7EqpElg4xy2OPwuVdTroBsw5GQ
         bHZxYzGmqSmaFljVTwBzvStD7XEj5G8SdzGEkC/qEb6soRPjdiqIB8enWM/HcetoMTZ2
         9lmcKaJq+Vem2wC+cYfLd8a+bVPvxu4XzOHbij7HrsG+uAWWR2N1U09kuq2Mi57yGBNp
         /e+78SvJTeujo60t/6pcNsae+AfMC5ApDliQZIb4sNxbp3I2YeYe88gTEAoNgJNqibNX
         st2/SfgutwS8erFUiIzQL/5NMnuzxqEvKef8BhX7VWlep03VeTPtNMaFFW1asLQVuW8W
         kqdw==
X-Forwarded-Encrypted: i=1; AL+hErGdKadiwCNlEc1rGanms3Dnvv1qx9gVwgw+uC+HSPIje9/oSNqu7iWWfLaTt+wiVdWFBIiuljsADaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8q4xsgN+0kVlYD3WkDz1cvD8aS0bsIzKSiIvML77yvZCvI8EyQ
	CpeNdeqzlatHCRYw7r9Q5T/VWfgMH7zq3CyPpYGeAaQPRyTkbDeDIAOO
X-Gm-Gg: AZFdTZeDvCVo8gAnqEPq6vf1LgoJzzLYda5QypuC1RCQjN5MdirYaCCYVX00xERrC8p
	UaUttqpUXNiK/aFSdiaoBGHrQ1nb08AWPdp4KIZQaXr3mdsW6isEesDjh1fDssjUJkKVjNb5mJu
	+33HuWACCx2C3uomCVl0jiyNUwVjO5S5A/Av5JdE9w9o0QDsW+0k0poXeQ7o6QDU5n+4S9AawkL
	fYyhyx8fKUoTJUWhYd7c6crgBVn+WM0mJgs+TjWaS2eeVITV22br9s5HEZkUrQXYyzurDQ/Ru72
	N7ud0dZnORAUCC2vsvkaUwosuwc+goRDl1qbSHzRxIUZwfd/BoxDr2techu2JaoRyd/SGnJlfuO
	J0rJNCLGFFBTf9TmShbujpCo2dI2GITUHrGxBf6xgcZMUonTpQP15lCAZrkzNi2RGrYpTqDeJc+
	J7+Avo6pU4eo4HqcmAMIy6QELX7Y53BO4bo0DHGmICaqQlDXRjC7feAsi1MY5ZsOVrotlOnVV9w
	Gqp5tiS0kIQRVPYlx1o393VC7Yh4OiRis/dZFMHs3wypYs3AT5gVyMNWXdSGhwvfceWtqPk4TTX
	7wxpzvmScPzTJ94f/fL9onauLGp9adUJqa9MBnqOLRYn3YR02k79Rg==
X-Received: by 2002:a05:7300:7c08:b0:384:3123:a0cb with SMTP id 5a478bee46e88-3856ff5b880mr51386315eec.27.1796041749319;
        Mon, 30 Nov 2026 04:29:09 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm24259053eec.12.2026.11.30.04.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:29:08 -0800 (PST)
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
Subject: [PATCH 3/4] iio: accel: fxls8962af: check WAKE_ODR in fxls8962af_read_samp_freq()
Date: Mon, 30 Nov 2026 20:28:52 +0800
Message-Id: <20261130122853.2473023-4-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
References: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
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

fxls8962af_read_samp_freq() reads SENS_CONFIG3 from the sensor and uses
its 4-bit WAKE_ODR field as an index into fxls8962af_samp_freq_table[]
without a check. The table has 13 rows, so a value of 13 to 15 reads
past its end. The driver only writes values 0 to 12, so this needs a
chip or bus that returns a value it should not.

Check the field against the size of the table and return -ERANGE.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan and UBSan. Not tested on
hardware.

I used an LLM to help write the harness and this patch.

 drivers/iio/accel/fxls8962af-core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/accel/fxls8962af-core.c b/drivers/iio/accel/fxls8962af-core.c
index fd00b1d3e876..cf55e7d45b6a 100644
--- a/drivers/iio/accel/fxls8962af-core.c
+++ b/drivers/iio/accel/fxls8962af-core.c
@@ -408,6 +408,8 @@ static int fxls8962af_read_samp_freq(struct fxls8962af_data *data,
 		return ret;
 
 	range_idx = FXLS8962AF_SC3_WAKE_ODR_GET(reg);
+	if (range_idx >= ARRAY_SIZE(fxls8962af_samp_freq_table))
+		return -ERANGE;
 
 	*val = fxls8962af_samp_freq_table[range_idx][0];
 	*val2 = fxls8962af_samp_freq_table[range_idx][1];
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260027;
	b=mkRO3sLdofWhikr4cNddUYWj+bBts0W1UxprE2mYgXWddxVhDokF8DP1+LfAXKaZzUvA
	 e5sdWUW3LriQhbKYj8rEalZP2Ogl5Lt2GMYJvZQuE6TU3HdKpAHu+IZWkoNKOBSnGWgoq
	 sMzKtcGLlr3cXIrQu/YqMEZZ7yqdwy/w8mvlFttrPHc3o/NA9eJiEzfT3x9G6YwJYRfwb
	 N1e/l0Q0KhwZq1ja3wd1nPcflLJyhXwN+6hGzo/RuWOw5/lnTmEw0tGPeaFMUxbHGx0c6
	 2C0m7nhaU+yhjWRiqd1zsvZ7wP7AW9RQ9Sl8Nl2j+G/TDkBFNXiwL99BRTNSiPe6k8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hn4gsm3+P2y/qoerVB7BlDM3XOUNP0q5ZAhSDiWAKfE=;
	b=q1eUbm1SqUdIJ8kGDoFDVLXAz+ODQdsU0mlMalvr9WfhPeum/+l5ee0e5fWwWJaHvEnQ
	 dBEcFvl8bP+N1doFaBc1Ux9+wtlttpd1CjSglREPorzj2a5nfyzJ/mJYiionbhAsTSsG8
	 mkDwFmKh8zYZCRfIn2VN9V/zYmv/hSPCgGxpk+mU2IRXOCpW5wwRnFkCN5lZf1EpNEy82
	 8QgUOpYEZh00pKasCKCgerq0oiC4pPYeAU/y99JdlrTAcfukP8CvE6KamU3hs1y9aZq50
	 Kde4aenriCCjx7Ju69qZcrmiRx7Vuk0QyD6lwQgG/JrSdwE3w2Rwm/gbcI1Dzn2Agwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEmEojX8;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FCB606A33E
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 14:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FCB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEmEojX8
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03eeda984so19219165ad.2
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260027; x=1797864827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hn4gsm3+P2y/qoerVB7BlDM3XOUNP0q5ZAhSDiWAKfE=;
        b=BEmEojX8r1JO5yYP+k8ez3WDP/ou1EnGTnS7+aGWjq/2b53PMvyPVYA/0tbGr+YBkp
         +ZpXN3Yh6+426+hI9UVBfgW/5pJP19NH1/IddiqOtPmHrjsSeaXTqECxfKJWEvO/yR13
         7Cp6X13pRXMCmw0lWDSVPlf5Q8XhbC/KJxIbwOlzov0Z6RJ0uGq8Q3fMwLvLQTUaeX1p
         tobuOKybeNQysJ/jgK+KaClfwa+b38RToWfXTzYwtqBiEmA/nSkvieGDBUYN6Kk47DcE
         Rq1l0f9mi8OrhRkMrDme5BTbqkwkt++swvNHyRsnwcCl5eZF+5Rl3E+GjCawK8DNLzKU
         PeSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260027; x=1797864827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hn4gsm3+P2y/qoerVB7BlDM3XOUNP0q5ZAhSDiWAKfE=;
        b=jgawceZgBvr0/lRQamUWlTlrfasz1ExNI+UPd/xI6iZU1Sg0w17m2r88RNL6AghWqw
         kbsEAlDMaSLyxn6D775l0SFaopoGTonfXfQRFYqvO49sYFGAW8nmtSNwrBD2gJLUZFYx
         ipunLFX5oWrucuznbZ04ZrfKOl9z8+xFQpbSAZbNJ6EgJz587GmZZ5QCv0g8TTEYdNaP
         7WHFwtdWOPhOuH3hq9FTFSVrN+9yqWuZwjf2S8wABgJ5l/Gpsh1/sIRi9bCsfoasFKAJ
         sYu/Y3vrJoqonhzi34adUhyfG11tlfEyX2t3jtGKQMUIy/Bom6yHc1tUM5Iy9ghK/m+z
         QzNg==
X-Forwarded-Encrypted: i=1; AL+hErHIsqB/95vJvSglW1OFCck/LYNmw7G3/jkG1wKDN2CbiIlA94hbK4hEOOvVDZ4GSK8rmypEyjovlFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH2zkDn+DIFJ/taejYHCI14IwoUXsB2XnVGH6mNyxVe/IoiobN
	sTrr2QBpEcyvgOU41jFCkZKofbTrcoFHv4VH4dnymvv3vak1skKyN/ac
X-Gm-Gg: AZFdTZfMxUNagh9ObPzP0wWitbChxIpMWXVB2mvyBqgfxsRQa5AuB7iBcg9KuX+RKN8
	CBPGMNkLMdHC05hoxfblkedhz8MYA3cMeKMXK+b69EQhuFgN0U4HzAbmAYQdq77DxTSM/0nNCmh
	O9CsuyHbk5N06lB0AR4JVvf0wTRKL3is6c9xnsq9LUJzfyBF2Olmp/zX5obzB321f465nOrKEU5
	anqLxD5v2GWjzC+mCmyhrAj8HqZ1hu9T5piiDYYB3CP5lft1cUgryXGR7yWKLxvMcLzElNvAyEZ
	xXoHJQSeVgmzO4gIUaNIoU8Xi1LLnAzi8dpGO/N/yfVg/N21nVwjQR8VObAytHz7OzD6DYu0uLh
	INlzgIXcigdbIxjbp8/0t6HHXa+OUdbaWuHH/YYHrs3PC1OLL793DhomFjettZmyCV6vu4nsUai
	qioMQbVS/9R6OUkh2FQyLlp8dFWSsUbBfr/dK9C90dI1HfrdYqHCIuV0ECbOMZTs9I9VT9ku6AJ
	vsRWaengjD8GerDAav76yQtMtdxunDn5h+uwldXEtSjmeHbtAamGbBeCYl+U9aTiZUF1aglR7dr
	89/0of1RJ8Lk8AzKRsGCJQBLeQ7MbeCeZ8CmKPvWFYDPgTchy5nVJaRZ8re868XWq4++9GamOv8
	dEUZTl+SD1/DMhgfr
X-Received: by 2002:a17:903:1a67:b0:2f0:340d:ddab with SMTP id d9443c01a7336-2f4a93e32femr46500525ad.57.1797260026816;
        Mon, 14 Dec 2026 06:53:46 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:b6e3:8617:d4dc:874d:91e2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm47389805ad.53.2026.12.14.06.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:53:46 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux@analog.com,
	Marcelo Schmitt <marcelo.schmitt1@gmail.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Subject: [PATCH v4 7/8] staging: iio: impedance-analyzer: ad5933: use x2 for 1023 settling cycles
Date: Mon, 14 Dec 2026 20:22:55 +0530
Message-ID: <20261214145256.196744-8-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214145256.196744-1-punnaysharma805@gmail.com>
References: <20261214145256.196744-1-punnaysharma805@gmail.com>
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

For 1023 settling cycles, the driver picks the x4 multiplier with a
count of 255, so the chip runs 1020 cycles. With x2 and a count of 511
it would run 1022, the most the chip can do without going over 1023.
Every other value is already rounded that way.

Use x4 only above 1023.

Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---

Notes:
    v4: new. Split out of "use masks for settling cycles", so that patch
    has no functional change.
    
    In a virtme-ng VM with i2c-stub, I wrote every value from 0 to 65535
    to settling_cycles and freq_points. Only 1023 changes: it reads back
    1022 and 0x8A/0x8B hold 0x03FF (511 x 2). Before, it read back 1020
    with 0x06FF (255 x 4). For every value, the readback matches 0x8A/0x8B
    and is the most cycles the chip can do without going over the value
    written. freq_points is the same before and after.

 drivers/staging/iio/impedance-analyzer/ad5933.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 844030cfd955..cfd5be67d284 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -450,7 +450,7 @@ static ssize_t ad5933_store(struct device *dev,
 		val = clamp(val, 0, 0x7FC);
 
 		/* 2x, 4x handling, see datasheet */
-		if (val > 1022) {
+		if (val > 1023) {
 			cycles = round_down(val, 4);
 			val = (val >> 2) | (3 << 9);
 		} else if (val > 511) {
-- 
2.56.1


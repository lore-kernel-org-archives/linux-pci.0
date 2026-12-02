Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796194814;
	b=hQH440Scn7FbqaafveqszLUWPyoZa0+CpMX04SQkfOjt+2fNMJyonJZZNYBE118FHphX
	 Wa978DoLKf95c17BzzQqLagecOPw6PhZOM3K1AH09E1EQ7FvSY2L76e/dZ92Yw5/gmLbj
	 76fF/MLn1frzAEM1kyK4BdHi+eZxsknQZfoF2kiHwyKjUcN/b6rPdsmMCjn/CBUIxvwrl
	 F84mrukgHkDE+84xmTo0pu52lo4eXnGd7SIQ0WFxtjqr+plkLmK4AV2QUUwWg7J69hyGt
	 bOUHn9d0dIRxIrmQbqoJOEYFCsJ/V3AgrbXA7Ssotwl8bGznlbsWE+/zLZxlkOhARmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796194814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
	b=AJtarvS1fapBy9+mbm26LUIXVvI1S3BhNi0+EtAyky4Usmd52kGNaxV/FmccM1rfZeFd
	 kaCkuaJv8qr/5UyKT+k93oGrqY1Obv6vNipqoR9wjqezHbLkL6bYFKPWsxUhCH4itK4HI
	 9x/0aSvyxu0LckSPc/zgcO6wMgJeQEfTfXEc6jJgeWpECXtMs276AZ2dFIMKkG9Fok2Rz
	 2O6Mqb8LrHRqyqI+LzFzOWu1hq6fyACadvUOB/rjjQ2CQilqxv27jENVnXeDpaiUQbPYp
	 urtewLHx1tASctCpNTscOBCfbyb/cA4SSwGVbmCeyCTc8DLv/2UsOwjmQ7IaUHovjQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hP7yLQDj;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D08606A32C
	for <linux-pci@vger.kernel.org>; Wed,  2 Dec 2026 07:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D08606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hP7yLQDj
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c337edfeso1563217eec.1
        for <linux-pci@vger.kernel.org>; Tue, 01 Dec 2026 23:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194813; x=1796799613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
        b=hP7yLQDjPiRlslOvVBaA6w8sDDOYLopmHi+6oadlgboSByDMvPRISs2BCRDJPXeh3Q
         2PaMDlnqt4mSFfK/4DNDgtKlU+wjrGrc0zmg4O00jXU6j5DC0vlYKtYZD59PC/zKs24v
         wkzE3utUY8HV4zW9k6XYKk7nKMBAT1/w3AaWT5tqrgUAhaeoa/AqM1hwwGh2GDTDGioV
         JdqPAf81Mv8TIQTOvXMGsWQqMLHRxyBWdaeWLQRPo/5j1tTW9JrTnay7Zai9mhlX/AtK
         5UplO1flDBmke5QPvNKFn/t58O1gvVouhliPdJrr8VXyiLkI8tgtvg53+NmqYFiLVngt
         KbqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194813; x=1796799613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+sB9HKyjDlAUS/fGs9ycoWfzbYrCY3Jrgtrcwd6Dk6c=;
        b=0p2yI2QNxEIqsrOFYxAlndy8WT1gZCsWVQtndHP7cPH2tv+PY7m1/nqQsdp1quvNOr
         leLn0BmZyaz1i+xX/+R/rA6gRYDEfHn4fqJhKZkFFQkz5870s+l1/vFfd2YX800OUffJ
         usnhxz2POPcAC+48W+I0Jr0gKBM4NPh0rYLMWjoIyyBbjzEXHmuJ8OyIRViCKjMAfWKG
         c2bFRR5W4ZZGSmOaT4cj00tzNmksG9z8bjpyfYlBDhaJBEe4zlM58ro+gqptQ9Rppv+z
         fHzgctufZpeOYIgSTMZ28kFHJuk8GCLRIr7cW/0YItRypXmrt2OZ69AYGvGJqm+GgirL
         gZ6g==
X-Forwarded-Encrypted: i=1; AL+hErFJrZOGMiDsqZNcWHCJyzRkeHPBGw0gq6peK58aMZdLoGc/yQBV4PpjXybcd5NNqVZsdSTfcej+lw8=@vger.kernel.org
X-Gm-Message-State: APuU4Z86NCQJMUANo3u48WRLdHtmFyEX5Asig9veJqQqU7mzSPLhXC8E
	RmktbEHmJTXDQYr6Zf+qvNAiFHpcHvcCU0RL7Jemx5LON1mcneYwGhHu
X-Gm-Gg: AZFdTZfaSu6eh+I9y0VvZJbD9o4FB6G8v3Hs3oUVq5QlkHViBnEkNXDNpP0Lf6wuuRB
	Y6YnEX7r8pHD2I5Jg9J2b3pNKJBDrXOHl2TOVtMYLlO6gcFvNj8LtrnQ8T4t2laon6CqTbxFWSg
	3gjyk/UcDthXTdQrldwyIUqHngl3jkmbx5oFprgkU68v0iCvUMnx1oYgPhgdCxWQlQJdzr0JtDH
	1zKxlRoj7V6NBUE+q29zJqQS3veUXK1Nic4i8cjnGgXiBirPFKNtohQGTiL9iu5SSnrxOQfnbTK
	ADH5+mQPAXuCW+ESgHPYTmZw8PqqwkIk7d3j6C1LFJ6NaBxsTijzmfk38GzzZ7eyrWWevuJsWpd
	UgUR5wnxuxFnzoQYTTDM5coPY2CHpd/YRyQIFzmABqfn4kqjrmAgoPA3ebnhneW6Zx30JMVO2lU
	Xtfwi0pCFBdrfOQBPwhlg4oLfRkVWEy5M/sI2W1McLFi3Zt0YfrI8/qFeTJcwfk/RR0SRWjzuGQ
	uD7Z8Q36EkN7I7vQnsDFKsCr0YfiilpBCk0KUGB11d6/ajdfOvnmEf+6/ksaOFowOkSV1Wkhrd9
	g837ViuKpXQ0uzLdL9C5tSczZ8EGBcmHFGNAa3TSx21wHjns+byiJoXFDDXdTgWGxya7jLUIsME
	qWoRjgSHT+VYvVpbetJIQoEQAu2Somv8Po/xJJlQU3O5qcn9dXNBa6DhZnJ7f7uid2ckNLlKDSI
	YJ7jkUsy1IWZsS2tUAsp1XqFXAoOmUsAtJTrqDc/ET8ANPs+Hpy8LiDdWV84eQqQOFYhZxJfMOV
	w==
X-Received: by 2002:a05:701b:2919:b0:1b3:a881:a67b with SMTP id a92af1059eb24-1b5568a8a08mr53238350c88.1.1796194813464;
        Tue, 01 Dec 2026 23:00:13 -0800 (PST)
Received: from cachyos-aura ([106.222.179.191])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm88070090c88.3.2026.12.01.23.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:00:12 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lukas Wunner <lukas@wunner.de>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Mario Limonciello <Mario.Limonciello@amd.com>,
	=?UTF-8?q?Francisco=20Beltr=C3=A1n=20Millal=C3=A9n?= <fbeltranmillalen@gmail.com>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PCI/PM: Skip the suspend_noirq config save if runtime-suspended
Date: Wed,  2 Dec 2026 12:30:03 +0530
Message-ID: <20261202070003.1435104-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261016214123.GA1884818@bhelgaas>
References: <20261016214123.GA1884818@bhelgaas>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Oct 16, 2026 at 04:41:23PM -0500, Bjorn Helgaas wrote:
> Seems ok to me, but would be good to get Rafael's ack.

Hi Rafael,

Could you take a look when you have a moment? It still applies to
v7.4-rc5 and pci/next.

Thanks,
Navon

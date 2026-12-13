Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185289;
	b=2v/4fgtsJZpWAELPG+8TF8UOJgY1JtQDLB5XF/XuIIP7l/qpuLLUbxEdpjwauI67GN5e
	 YwmCCg6fPRyIKXjcy+0Y44JZYzOw/Tw1Pyn987uCpB8DoZ+NKQs/xsZtLL3MPqW/95FFD
	 TVnFQNp4eYklEwQc2Ln1Dzda5u/whrPhokOBYdhXDqBimhT4WEkjnHj61+oSqTXnRuYfI
	 VBL+PHDl/CvATPLuAwwZfNRckl8Zb1D91MqOqH7nzimW8i32RlZSWYNQJVV438bjRXqCT
	 NO8Kvc0nEKSbWkWD1pp1z8DXLW1dBQA8OuogB4U9MzXUwBeD6NzGyYIWHC9jU29JFAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185289;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aC4kiCWFPvt/EJG3vS1TLZCoczrJvzxVy/eq+9j2tcA=;
	b=paAsgo4+G06hkvRHacHCUEEfdUP1K8UCQOLLkgCeDXSEA/EcbbyyQDFR7O8vTueioPCE
	 yC57z89oi3j+meTjGtAZCKRGH8o5ULpy6Mf+oiPk550z34hYwvrCCl9mStKoyoUlI+Lo6
	 nPnEOGmSHF5iiAxly4rowhs1wIDZw4OhGWAkdxqnG0f0pPC/9icg0112fU8ISHaP5v8kT
	 pcoSkF/bo4IrsiKmdi1+bo2Ut1r23cdaqvu60OnSU874aQt/vG6iF6UOESAEqF5mpzC2V
	 Eg9P6q133n9KuB0GkEM3JjNY/qWecKKeNIwu2OYvUEupTtR89s7nVokQe5SEgJBGT+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c26VmDZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6295606A33E;
	Sun, 13 Dec 2026 18:08:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c26VmDZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10C41F01562;
	Sun, 13 Dec 2026 18:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797185289;
	bh=aC4kiCWFPvt/EJG3vS1TLZCoczrJvzxVy/eq+9j2tcA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=c26VmDZI5nyazAIacBxJ0VrdpoYI34Psp0bpowyySevXtFys2SgM1WmCN0FabJRHX
	 CfXicjkV7BYsw/yXnYu8XBZRVgUzwGpZC0QDKHtu+VFpH4hCElmnR2Pz/P9ciawv7P
	 4rSIPEknMAlh+KDOAsREcoXmnwrSyAt0TlcRpM0zDqnxJYJ6e0PwUtqyaHIAKRjtrX
	 QY4POLBRHzB64KUGoQYHP5Ao/OpHYGpCQu+p0EeuCtc2cIP0/XnYo1FVBQHLIT6INk
	 P/26M4FdbpRhQXjZDq4Bz+Hq1HfrZqISFlylBNYsvKG0yEdjF3TAYsQ5FF1P3HD7cF
	 Jew6+mhbA87dw==
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 01/18] liveupdate: Export symbols needed by modules
From: Pasha Tatashin <tatashin@kernel.org>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-pci@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@nvidia.com>, 
 Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, 
 Mike Rapoport <rppt@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Parav Pandit <parav@nvidia.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Paul Walmsley <pjw@kernel.org>, Pranjal Shrivastava <praan@google.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
 Vipin Sharma <vipinsh@google.com>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261202003955.3607156-2-dmatlack@google.com>
References: <20261202003955.3607156-1-dmatlack@google.com>
 <20261202003955.3607156-2-dmatlack@google.com>
Date: Sun, 13 Dec 2026 13:07:54 -0500
Message-Id: <179718527471.320979.2015667908123658547.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=312; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=h9cqNMGk+mcXep7MEvFuIPsXP8ryzsH57P7dK22js2g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrHt79QsJWIP9txQvxjFCRdMjXZm5uiJYCqRaWV
 qw4IF6g4eOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCax7e/QAKCRC7dyhM23N6
 3nRHEACQON3QEsF91XNeKSHHreo1fnIaD3d06lipqGgQAHJjKxuZauOSejZ+Xiq9rbh3lel4rYt
 pG1Rucm9epfel3t8KZeap4qmVXy1KvtWgD6J5yXe2FevqZYjGm67vse6wcQN7gGlTs68JVoFDvt
 0z6e39c50JD/dqXWbTLUEZcXR3OaLmWOnUDQL0Nqzln8le2c+Ftl3PbtnxE6R1cbfuihyzjzWhF
 hlxaGcRKWPmOBJMThxwLycYVfBzN6524GQUNNZGMy/oxpBE7kwSlStXMDt/Aondos+/SdtQjapL
 oJWG59QJcbrwBjYlGVmyDGh8UFxfUcIrA0veVVM/pHIA3MnaRBzU1pUbX/1pyEmtzUhgzjWHJv9
 1oN1Gjqt6oi24azIoJiio0q1lTK+efKAzE4rxKf4PKU4FmSOaJqiegWyX1EjoGzvUkKAT6MP7OY
 1Y95gnM4XfbUlbYHQyquP1C9cSOSSKpEvMjn6fBgVbaFoobUW3PKtvjaPaLsb+o66z39gpaz9/0
 DLW+lZmeAs7VtORNzwOrot/N9TdxzZvR1YrVe1zMsy6T+fFUHXBzLXPRnPH3gUalhjpTR10Qx2V
 RSrAWaaaa9Z2xL0vhNCCQpv8z8lWZsyik6EKoOKcFiRHNCURqXDQDeg6hjMXiJzXEkZU7r7jzkN
 29jHPdQDw5NeXwg==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Wed, 02 Dec 2026 00:39:38 +0000, David Matlack <dmatlack@google.com> wrote:
> Export liveupdate_register_file_handler() and
> liveupdate_unregister_file_handler() so that drivers built as modules
> can register Live Update file handlers.

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha


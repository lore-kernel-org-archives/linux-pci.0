Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797271793;
	b=fb27+3xl+M6NgX8iLk6Bnl+4HxUONkQX6ATv9bdFlTPLO0NvC5DuuK7OLnThkj4tsjci
	 KX+OwjCwIofRqy6dXxmFNPp32nCt6P3BvMKwxtdDFGudnrNnc2wyd7W1dD9tAL51DpDJt
	 PzasLmhezwjaQFnO9fh2d/Oo2uQxj82FOklZrm+zhNjVS0eo7ofHqizYJmVD1dwHh2MKv
	 e5cXxjRPik+h6CtBziKJR4Xw5ron3d3KhFx8FOQ7njO0/dbKvkq+udks8afT2hSw+jJXo
	 JXpa3A6HR2tqEYh41JvZmpZ4oQo59jAm0CGBh8eNf/9UBA6/E+W010G7ZwPZeaMCpBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271793;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=omzrv5RqJZtIMt6oNvzFSA5Qb3RC9mYsAdrj9itTDYo=;
	b=AhVUrxdOd5VLS5vDNT6EYbQIHEh4n5QYC+DQmi+8beJZKQSYoyCRwCXrhC0K2XetxKtQ
	 RCKDcO4wIqMZ3hp/+B8M4XAgiUFxGXi78TbvIT8sscJUdHij78C9hONIdjzuTp9jwh9KA
	 qdAxBacAgtFdoyfO+tW9OzcZ1rWygCDMlcIbKA9lDZXToPV46g3nZbErEML0VuJyBiwpm
	 b+aEu8piNLwcXEDS9xg75IfcBloyrldWKdjseZv5hEPXNiL7/yvb96Dorqkt+bSRPPe2O
	 KRP6izunx+hf7YeIT4COxLh3dswZIYsO4RjEnBici1cZTK2TewwKcVFsUM+cgTgC1uQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M1OlAA19;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.54
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011054.outbound.protection.outlook.com [52.101.57.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECFE606A31D;
	Mon, 14 Dec 2026 18:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECFE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=M1OlAA19
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oHtaenhR4lLrGMivPereiH4WleZyjTDNNB6S40T+A7mry3x0b5QT5CkyE+vkIF1o3XI2x+YtVfovcQRq13+IOu1nVpeTJsB98w/rimkeevSVyAVURHbVIzst0dcL/vt3JDpwTt+ak2SimR73DTFLezxpDXK2V0m8bMfJ8TZtFeckN0pNR+MYuyfmqQ8lN3k2X5ep+ihpMRYk7eNJeYqKOnqoxtcHQCJyCvoBqLgzXo6IagTwUVMTRccE2hZM4SNbTFk9x+CXa7HaHiY1obY0fE5Vzbj9wkp8GbKFsFhfGTHaI2uhPzyuX2jugRKh5E9/uw3HE/uHuj7fDHZ2eBX2BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=omzrv5RqJZtIMt6oNvzFSA5Qb3RC9mYsAdrj9itTDYo=;
 b=sueu7UzFeqnrxFKrVnInOEjHWXwf67AE6aMwAAq0lgvdn6XhSn5dLHYcjR9LFnrMj8mpQrCxjXfhkNbY5Lwq6DDize/l9Ru9/TNARp1qs+AwZaRfgO7zs/m5LFWibcxk/FezZvSd26V2WDcbNfMu5ETDOsBfJXthFis+mU972eSRIih8SGwW1LqhpOP18TimwgvI8XeIS5M0Kx8nujfrnwdlqC7i9s1LNDwI+yyru0lYkPFynpHKMlssGiRw8Wxx+tvmSGXeKrl2MZgfDkP78jZ7wOm7O753ennWtMlo2MstMsgpnmyliFf3nJZ/yGMehkZVQ3k6jGeWPKlad4lyMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=omzrv5RqJZtIMt6oNvzFSA5Qb3RC9mYsAdrj9itTDYo=;
 b=M1OlAA19TkgyU+tpEvpq91UgQudBuDasfOFRgi3r8/+Ox9mT4/l2a/y3U8l+HG6sNIlmXZuKqUA1LPlMjEK6sHSGDKTQVflaT7JftJe3OXspJKurIKyHPosYwBqG8ShyD4cIIBlgom2vpUbeTz6TamaAunxtvPlTRX12MteXo4w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV0PR12MB174539.namprd12.prod.outlook.com
 (2603:10b6:408:609::17) by DM4PR12MB6064.namprd12.prod.outlook.com
 (2603:10b6:8:af::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 18:09:49 +0000
Received: from LV0PR12MB174539.namprd12.prod.outlook.com
 ([fe80::65e3:7dfd:d9f3:bfda]) by LV0PR12MB174539.namprd12.prod.outlook.com
 ([fe80::65e3:7dfd:d9f3:bfda%6]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 18:09:49 +0000
Message-ID: <85d7bc6c-91c0-4a48-acc1-fae1f240aa71@amd.com>
Date: Mon, 14 Dec 2026 23:39:43 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] misc: PCIe driver applying a DT overlay for AMD FPGA PCIe
 endpoints
To: Greg KH <gregkh@linuxfoundation.org>
Cc: "arnd@arndb.de" <arnd@arndb.de>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 devicetree@vger.kernel.org, devegali@amd.com
References: <543323c8-a9cd-4fc1-a714-c99a9c3899d5@amd.com>
 <2026121448-overfull-singing-38ba@gregkh>
Content-Language: en-US
From: "Gali, Devendar" <devegali@amd.com>
In-Reply-To: <2026121448-overfull-singing-38ba@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PN4P287CA0126.INDP287.PROD.OUTLOOK.COM
 (2603:1096:c01:2b2::9) To LV0PR12MB174539.namprd12.prod.outlook.com
 (2603:10b6:408:609::17)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR12MB174539:EE_|DM4PR12MB6064:EE_
X-MS-Office365-Filtering-Correlation-Id: 7b9683aa-938e-43e8-c039-08df5a0d7140
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|5023799004|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Goo/NSErKxFG1LrWRPTsFKxUwvLvmd20MGyiyVbw1RPcvIUzdI+XaTPnjq5g3NJAL8ovQ2By4ddQa2OMttdjXecyKIG/YJsxyxN17efhtbrYF7cmsxfvdMlayzJ5WNuHP1XjoEJzwmOm86q41k0j6VBxc6Mr1gqW9QZtFz0Bhv5sJc3mJyjJb+tsOvqzIVO9FML8s9dU+3ZTSJoEbUWuyVR+8WFk12teuftYWrJeiy6asCLTjMVs9u+UcK6oGF6b1YMHPj/aWpJ+G6Zl+QtdRvyS9vO8OZsn0bw3zJ+yy9N9DtyjmN2c2Vc6G69OnFTfp+kvAtof31cI3JwPThvzdth8BnTLWGKjbt0zx3AORRXNBEmOedr26oghom0HYiSw8Kn8ZBakSZrF0kKB6TxNjQET8QiJV+HAuJCOKTM82GP5IQyEbr4BaFMDQNKGS6W9d52d8kIVlM4QFVCInHNp6cfNlHPxSAJmg6Gv3V9mzs4U5XEirhTiC6+b0RkaYLUH5qb0zCcuAJ0nnmw+ojdAbxcqn+c6J257vA7avHZORtmCR0wFm4kCHhEjgiihOdvUEAiAfxa8hHp+6n9EQFRxnbJ1KpLUDaX3x4SYUkYS9qZOwasbaECRvpbOPFcvaCELV1lfHnhVRRX/7/nQR1ygMXw8DR1Mm63yzmc/I6n92/Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV0PR12MB174539.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(5023799004)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cW8wSGxoc3VBVTB6OUZRM2EyemlrNThJMFdPR1BUaG45azJlWGNKSUZyZldR?=
 =?utf-8?B?QS9xekErTGFqZUFuYVg3b3puRDNIbDM5R3poMFZOdTJDUFQ1UkZ3ZzdEQmpG?=
 =?utf-8?B?QUxRWmNpWWtUdlVxS1lMQ3lJakJRVTBLMU9yTTdkM2tpMXdEZ0VvRUxxbU9m?=
 =?utf-8?B?NDc4YXBQUFlVL0daZGZMZWNjdVlsV3BCR2N0bCtjY2F1U0YrcHRNWnZLSktx?=
 =?utf-8?B?Nm5tQ0VVN2dRaFloR2pMVGxkYW81dWpYK2hyaFhTSUlsYklJZGFROVk4bEpK?=
 =?utf-8?B?Y3krOEFsdVhOckU5UHVvUHQ3ckNHSSs5SEt6YjkzTEtuSTRkSVA1WmtYT2t3?=
 =?utf-8?B?aGlSSHNWL1ZIRDhES04wS25DZmhiLzhpTjlid0hFSVpqdmx4MmpJQ2pseWdn?=
 =?utf-8?B?R0FDRTZJRnJxd2tlZXkrL0hYRjMzNXFXMnBnb21MSDl4YkN5YmF0b2FhWlY4?=
 =?utf-8?B?V2ErVXZveHhvTTc5ckZxYU5CNFp3U1pCQ0JGWEJqT2sySGQwWEJ1cWNBcXVm?=
 =?utf-8?B?dkp4UW1UcmhoVisxVHNhLytWZDFWMzJVM0VRbjV5UUc0M0hGajJHV1p3S2hx?=
 =?utf-8?B?S0xwOS9WTVRCYlBFV1BpTzBXbXJGWnpjdTFyYVZyUGMzR3hrY3VpMmk3cnpE?=
 =?utf-8?B?K2YrenhCam5QNzdHVytyT2NJYlNaT2d6bnBkaHRRMHJGcXhlaUNtTUhJLzY2?=
 =?utf-8?B?ZkhiMXMrTTZDYkhqZmx6TE85aHB2WUh5MXBUR3BtWE5Bc1lOMStzaEkyeGJM?=
 =?utf-8?B?ZlNJWnMxWk1zamxZcVFHQWxpbDFLb0lmZ3dCYkVzMHlTKzFCcmlMTjdLWjRV?=
 =?utf-8?B?azBEVk9HTlFXNmtFTUlzOTJ6Tmo1MHVUYU0xZnRqU3NaMmtYU1l4dlRQMkd0?=
 =?utf-8?B?UjByTmhVSWJBMXNwTkhYenFhZFA4MUZ2b01kQ0xtb09FcmUzVDhHRzUvTG9D?=
 =?utf-8?B?aWVwU0I5bEx5WHVEeS9ia0E1QjlvNll0RUJGbGFWS1FvODBrZDVpKzh5aGF5?=
 =?utf-8?B?MzY5TTFDOE5wY0NEa0hocjBDM2M1a0lyaE5sYUEvOEIrZDhaTTNyc09EYVpJ?=
 =?utf-8?B?K1JhMEVXVElPYnJsZkZWVllLRWV4UmJEbWswbitmSHJwbzJiODhieFptN2hW?=
 =?utf-8?B?K1Q4UnQ4dytadkdvN2VWazQxaDBva1BwRlE1cjVqRlRKbWxLd3c5Z1JUWGRs?=
 =?utf-8?B?TEM1aURPaFVEQWh1VERDdU0rZ3VyelBOb0piTk5xTDlMcU5oUDAyUDArQm5s?=
 =?utf-8?B?S1R3QzhwTWNsSmJIMkVmaWJNSi8wUFJKKzBvL2ZvdG5KUXU3b2lUcXVrVTBD?=
 =?utf-8?B?cE5WRmJjNmdoOHpxTmVXcDVwWVBERmRvdS9EUHkrZXZDbXQyTFRNWUJ0ek9v?=
 =?utf-8?B?SFFxNWxyNlBVU0ZBd0pkeHVnYnFVVjhaY1Z6blEwVzZaUnI0QW1OaGhIY2Y0?=
 =?utf-8?B?cWxwTTNtSUtYczNjKzhSRmRhaTFzQ0RncXprUm5aRzJmZjlKcFJOdEwyY0NM?=
 =?utf-8?B?bW9DK3pybHppZ0NsMWlSeGd2RTRpNXkvOWl5bDNOWWlKLzZtQm95ckdXNHpH?=
 =?utf-8?B?Z2VwenkzU0d0UFFxaHZtY21DckhVUmd2MDE0WVBQYjRNTzdxTEJxV1F2bXp5?=
 =?utf-8?B?T3hpL0hwZ1VKeXZGZG1aellSdEVJUmdoa3FoMk93UWJWSWsweFR4LytxUk9O?=
 =?utf-8?B?aDhXZSt5RFdCMWdQcDA5OUNBRHR2cmFic0x5dUdFMHZQdk1IbTFnTURxbzd3?=
 =?utf-8?B?b0VaWmhnM1NvbXBieUlWcXVuTVdWTjloSEYzZmoxZDdQMm9lYUpIZ2JBdW9t?=
 =?utf-8?B?MjRlTllqQ3BaL0FVU2dOKzMyZWlHM1ExSnlPTGdaR2tHZDVHTjBKOE9WZWVI?=
 =?utf-8?B?VUpjMWFvQ2JqTlNGcE02V0dPeUNrVDRQTk11U2ZuLzBjV1VXcElha3FRSnFU?=
 =?utf-8?B?RGkraHRLT05oVHQzMzhhSjI2S256bExxbElrQ1pMVGNsRkJlNWhucWV2azhQ?=
 =?utf-8?B?MDNqVGYrem0rUDlXSGFpcWpHMEVKSHA5OEpvTEJzM2xsWXNFcDBqYXI3eHh6?=
 =?utf-8?B?UUwva0tWREM4V2JHVUJDRW5GV1E4ZFBHS3lvSDZCNjM0MTkySkxRcnIzeXpl?=
 =?utf-8?B?dlIyQTl4RW5CRzExNms3MVNtRmU3LzFhYWJmVTQybE5iYXcrNmE1Qml5NzJQ?=
 =?utf-8?B?Wk1hTDdBRytUUjFuemlGS0h5MnJPa1lFSVhlOTZwaFZYaWMwMU43dkhIK0Nw?=
 =?utf-8?B?Nk5LZTlZU2Rqdkp2MXpkNnhESm1GaFMxNUVPUDRYdk0zeWNmTm90bUgvMGtF?=
 =?utf-8?B?TnZNaVlXWHFPSUo1aEJ5L0podHpGc3hhNERSTEh5TUgyTXJzTmVKZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b9683aa-938e-43e8-c039-08df5a0d7140
X-MS-Exchange-CrossTenant-AuthSource: LV0PR12MB174539.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:09:49.2424
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7BZ8fuGv0SAe1Q/Wa1XIFl9YmiySnpvuj3cCh08yn2p3a84KUebccbLnzFRYC59N59pvQpV/RH2cuqXTYhbfVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6064

Hi,

Thank you for the feedback.

On 12/14/2026 12:49 PM, Greg KH wrote:
> On Mon, Dec 14, 2026 at 12:03:22PM +0530, Gali, Devendar wrote:
>> Hi all,
>>
>> I would like early feedback on the design of a new PCIe driver before I send
>> patches. The code is ready, but I would rather settle the architecture first
>> than iterate on a patch set built on a model you may not accept.
> 
> For kernel code, we want to see stuff that works first, as that way you
> have created something that actually solves your problem, without
> wasting all of our time debating design.
> 
> If you really want to debate design before sending code, then work with
> your coworkers at your company, as that's all of your job to do this
> thing, not us, right?  Why trust us, who don't care if you have a driver
> for your hardware at all, to take the time out of reviewing the 2000+
> patches we get a day to work on design for a device we will never
> actually use on our own?
> 
> Not trying to be snide here at all, but really, do a first pass of what
> you think will work here, get your coworkers to review and test it, and
> then send it for review by the community.  This is nothing new, you all
> have been doing this for decades.
> 
> One tiny comment though:
> 

We will share the complete working driver patch series for review.

>> a. Allocates MSI-X vectors (up to 32) and exposes them as a
>>       linear IRQ domain, so overlay children can use it as interrupt- parent.
>> b. Gets a device tree overlay (DTBO) and applies it with
>>       of_overlay_fdt_apply() to the endpoint's PCIe OF node. In order of
>>       preference, it comes from:
>>         - an xz-compressed DTBO in BAR1 (a BRAM in the FPGA),
>>         - an uncompressed DTBO in BAR1,
>>         - a reference DTBO embedded in the module (fallback only).
> 
> Why in the world does a PCI device need a device tree?  That's not how
> PCI works.  Yes, you are a fpga device that can be "anything", but
> really, this is odd.
> 

For the Device Tree overlay approach, we referred to the existing 
upstream LAN966x PCI driver (drivers/misc/lan966x_pci.c), which uses 
Device Tree overlays to describe non-discoverable peripherals behind a 
PCIe endpoint.

Our FPGA endpoint has a similar requirement, as the peripherals exposed 
through PCIe BARs can vary depending on the loaded bitstream.

>> d. Calls of_platform_default_populate() so the children bind to their
>>       existing drivers.
> 
> platform devices can not be on dynamic busses.  Full-stop.  Please do
> this right by using the aux-bus.
> 
> thanks,
> 
> greg k-h

